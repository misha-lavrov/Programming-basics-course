# Генерує окремий модуль IntelliJ IDEA для кожної папки заняття semester-1/<block>/src/<lesson>.
#
# Навіщо: у прикладах заняття класи лежать у default package (щоб працювало `java File.java`),
# а різні заняття мають класи з однаковими іменами (Book, Dog, Student...). В одному модулі
# IntelliJ вважає це дублікатами. В різних модулях — ні, тому модуль на кожне заняття.
#
# Запуск (з кореня репозиторію):  powershell -File scripts/generate-idea-modules.ps1
# Запускати після додавання нового заняття з прикладами коду. Результат лежить у .idea/
# (воно в .gitignore), тож скрипт треба запускати на кожному комп'ютері окремо.

$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$modulesDir = Join-Path $root '.idea\modules'
New-Item -ItemType Directory -Force $modulesDir | Out-Null
Get-ChildItem $modulesDir -Filter '*.iml' | Remove-Item

$utf8 = New-Object System.Text.UTF8Encoding($false)
$entries = @()

$blocks = Get-ChildItem (Join-Path $root 'semester-1') -Directory
foreach ($block in $blocks) {
    $srcDir = Join-Path $block.FullName 'src'
    if (-not (Test-Path $srcDir)) { continue }
    foreach ($lesson in Get-ChildItem $srcDir -Directory) {
        if (-not (Get-ChildItem $lesson.FullName -Filter '*.java' -Recurse)) { continue }
        $name = "$($block.Name)_$($lesson.Name)"
        # У .iml працює лише $MODULE_DIR$ (папка самого .iml = .idea/modules), а не $PROJECT_DIR$.
        $url = "file://`$MODULE_DIR`$/../../semester-1/$($block.Name)/src/$($lesson.Name)"
        $iml = @"
<?xml version="1.0" encoding="UTF-8"?>
<module type="JAVA_MODULE" version="4">
  <component name="NewModuleRootManager" inherit-compiler-output="true">
    <exclude-output />
    <content url="$url">
      <sourceFolder url="$url" isTestSource="false" />
    </content>
    <orderEntry type="inheritedJdk" />
    <orderEntry type="sourceFolder" forTests="false" />
  </component>
</module>
"@
        [IO.File]::WriteAllText((Join-Path $modulesDir "$name.iml"), $iml, $utf8)
        $entries += "      <module fileurl=`"file://`$PROJECT_DIR`$/.idea/modules/$name.iml`" filepath=`"`$PROJECT_DIR`$/.idea/modules/$name.iml`" />"
    }
}

# Кореневий модуль лишається (без source-папок), щоб не конфліктувати з модулями занять.
$rootIml = @"
<?xml version="1.0" encoding="UTF-8"?>
<module version="4">
  <component name="NewModuleRootManager" inherit-compiler-output="true">
    <exclude-output />
    <orderEntry type="inheritedJdk" />
    <orderEntry type="sourceFolder" forTests="false" />
  </component>
</module>
"@
[IO.File]::WriteAllText((Join-Path $root 'Programming basics.iml'), $rootIml, $utf8)

$modulesXml = @"
<?xml version="1.0" encoding="UTF-8"?>
<project version="4">
  <component name="ProjectModuleManager">
    <modules>
      <module fileurl="file://`$PROJECT_DIR`$/Programming basics.iml" filepath="`$PROJECT_DIR`$/Programming basics.iml" />
$($entries -join "`n")
    </modules>
  </component>
</project>
"@
[IO.File]::WriteAllText((Join-Path $root '.idea\modules.xml'), $modulesXml, $utf8)

Write-Host "Створено модулів: $($entries.Count)"
