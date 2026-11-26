# Stitches src/pages and src/partials into the five site HTML files.
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$pagesDir = Join-Path $root 'src\pages'
$partialsDir = Join-Path $root 'src\partials'
$pages = @('index.html', 'about.html', 'investors.html', 'contact.html', '404.html')

function Read-Partial([string]$name) {
  $path = Join-Path $partialsDir ($name + '.html')
  if (-not (Test-Path -LiteralPath $path)) {
    throw "Missing partial: $name"
  }
  return ([System.IO.File]::ReadAllText($path) -replace "`r`n", "`n").TrimEnd()
}

function Get-Visible([string]$html) {
  return ([regex]::Replace($html, '(?s)<!--.*?-->', '')).Trim()
}

function Add-Indent([string]$block, [string]$indent) {
  $lines = $block -split "`n", -1
  $out = foreach ($line in $lines) {
    if ($line.Length -gt 0) { $indent + $line } else { $line }
  }
  return ($out -join "`n")
}

function Get-BrandLinks([string]$brandsHtml) {
  $found = [regex]::Matches($brandsHtml, '(?s)<li\b.*?</li>')
  if ($found.Count -eq 0) { throw 'brands.html has no brand tiles' }
  $items = foreach ($item in $found) {
    $chunk = $item.Value
    $nameMatch = [regex]::Match($chunk, '<h3>([^<]+)</h3>')
    if (-not $nameMatch.Success) { throw 'brand tile missing a name' }
    $name = $nameMatch.Groups[1].Value
    $href = [regex]::Match($chunk, 'href="([^"]+)"')
    if ($href.Success) {
      "<li>`n  <a href=`"$($href.Groups[1].Value)`" target=`"_blank`" rel=`"noopener noreferrer`">$name</a>`n</li>"
    } else {
      "<li>`n  <span class=`"footer-static`">$name</span>`n</li>"
    }
  }
  return ($items -join "`n")
}

function Set-CurrentNav([string]$headerHtml, [string]$current) {
  $script:currentPage = $current
  $rx = [regex]'<a\b([^>]*?)>'
  return $rx.Replace($headerHtml, {
    param($match)
    $attrs = $match.Groups[1].Value
    $nav = [regex]::Match($attrs, 'data-nav="([^"]+)"')
    $next = [regex]::Replace($attrs, '\s*data-nav="[^"]*"', '')
    if ($nav.Success -and $nav.Groups[1].Value -eq $script:currentPage -and $next -notmatch 'aria-current=') {
      $next += ' aria-current="page"'
    }
    return "<a$next>"
  })
}

function Expand-Includes([string]$html, [string]$current, [int]$depth) {
  if ($depth -gt 6) { throw 'Include depth exceeded' }
  $brands = Read-Partial 'brands'
  $partials = @{
    header = Set-CurrentNav (Read-Partial 'header') $current
    footer = Read-Partial 'footer'
    brands = Get-Visible $brands
    'brand-links' = Get-BrandLinks $brands
    express = Get-Visible (Read-Partial 'express')
    documents = Get-Visible (Read-Partial 'documents')
  }
  $script:partials = $partials
  $rx = [regex]'(?m)^([ \t]*)<!-- include:([a-z-]+)([^>]*)-->[ \t]*\r?\n?'
  $next = $rx.Replace($html, {
    param($match)
    $indent = $match.Groups[1].Value
    $name = $match.Groups[2].Value
    $attrs = $match.Groups[3].Value
    if (-not $script:partials.ContainsKey($name)) { throw "Unknown include: $name" }
    $block = $script:partials[$name]
    $attrRx = [regex]'([A-Za-z0-9_-]+)="([^"]*)"'
    foreach ($attr in $attrRx.Matches($attrs)) {
      $token = '{{' + $attr.Groups[1].Value + '}}'
      $block = $block.Replace($token, $attr.Groups[2].Value)
    }
    if ($block -match '\{\{[A-Za-z0-9_-]+\}\}') { throw "Unresolved token in $name" }
    if ([string]::IsNullOrWhiteSpace($block)) { return '' }
    return (Add-Indent $block $indent) + "`n"
  })
  if ($next.Contains('<!-- include:')) {
    return Expand-Includes $next $current ($depth + 1)
  }
  return $next
}

foreach ($page in $pages) {
  $sourcePath = Join-Path $pagesDir $page
  if (-not (Test-Path -LiteralPath $sourcePath)) { throw "Missing page source: $page" }
  $source = ([System.IO.File]::ReadAllText($sourcePath) -replace "`r`n", "`n")
  $built = "<!-- Generated from src/pages/$page. Edit src, then run npm run build. -->`n" + (Expand-Includes $source $page 0)
  if ($built.Contains('<!-- include:') -or $built.Contains('{{')) {
    throw "Build left a marker in $page"
  }
  [System.IO.File]::WriteAllText((Join-Path $root $page), ($built -replace "`n", "`r`n"))
}

Write-Output ("Built " + ($pages -join ', '))
