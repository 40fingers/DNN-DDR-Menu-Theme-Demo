# DDR Menu options not yet covered by the demos

Analysis of all `<dnn:MENU>` usages, `menudef.xml` files and templates in this skin (2026-12-04).

## Already covered

- Template types: Token (`.txt`), XSLT, Razor (`.cshtml`), built-in `DumpXML`
- `NodeSelector`: `*`, `+n`, `-n`, `0`, page names (`B-A`, `Admin`, `03`), root/depth offsets (04.00)
- `ExcludeNodes` by page name (05.00)
- Node properties: Text, Url, Enabled, Selected, Breadcrumb, First, Last, Icon, LargeImage, Title, Target, Children

## Missing

### Skin object attributes / child elements (`<dnn:MENU>`)

- [ ] **NodeManipulator**: custom .NET class (`INodeManipulator`) to filter or change nodes, e.g. role-based filtering or adding non-page nodes. Needs a compiled DLL or `App_Code` class.
- [x] **IncludeNodes**: the opposite of `ExcludeNodes`, show only the listed pages. *Done: 05.01-Demo-Skin-DDR-IncludeNodes.ascx*
- [x] **IncludeHidden="true"**: include pages that are hidden from the menu (footer / service menus). *Done: 05.02-Demo-Skin-DDR-IncludeHidden.ascx*
- [x] **TemplateArguments**: pass values into a template, e.g.
  `<TemplateArguments><ddr:TemplateArgument Name="RootClass" Value="dark-bg" /></TemplateArguments>`.
  XSLT receives them as `xsl:param`; Razor as `Model.Name`. *Done (Razor): 06.00-Demo-Skin-DDR-TemplateArguments.ascx, still to test in DNN*
- [ ] **ClientOptions**: options for client-side scripts of the menu.
- [ ] **IncludeContext**: adds page/portal context data to the data the template receives.
- [ ] **NodeXmlPath**: build the menu from an XML file instead of the page tree (custom/external links).
- [ ] **NodeSelector / ExcludeNodes by TabId**: e.g. `NodeSelector="57"`. Keeps working when a page is renamed.

### Menu definition (`menudef.xml`)

All current menudefs only contain `<template>`.

- [ ] **`<stylesheets>` / `<scripts>`**: let the menu load its own CSS/JS (fits MegaMenu 30.02, Accordion 30.01, jsTree 30.00, which now load this from the skin).
- [x] **`<defaultTemplateArguments>`**: default values for TemplateArguments that a skin can override. *Done: Menus/06.00-DDR-RAZOR-TemplateArguments/menudef.xml*

### Node properties / template features not used

- [ ] `Description` and `Keywords` (e.g. a description under the link in the mega menu)
- [ ] `TabId`, `Depth`, `CommandName` / `CommandArgument`, Razor `node.Parent`
  (the Razor demos track the level themselves instead of using `node.Depth`)
- [ ] Token templates: only one basic demo; conditions like `[?ONLY]`, `[=DEPTH]` and template arguments are not shown

## Suggested order

1. ~~TemplateArguments + `defaultTemplateArguments` in `menudef.xml`~~ Done (Razor, 06.00)
2. ~~IncludeNodes + IncludeHidden (footer / service menu demo)~~ Done
3. Menu-specific CSS/JS via `menudef.xml` (move MegaMenu CSS into its menu folder)
4. Description in the mega menu
5. NodeManipulator (separate demo with a small C# class, e.g. "only pages the user can edit" or "add an external link")
6. NodeXmlPath (menu built from XML)
