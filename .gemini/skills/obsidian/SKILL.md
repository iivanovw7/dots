---
name: obsidian
description: Manage, search, create, and update notes in the user's Obsidian vault. Use whenever interacting with the Obsidian vault, notes, cheat sheets, or knowledge base at ~/Sync/Documents/Vault.
---

# Obsidian Vault Manager

This skill provides expert instructions and strict standards for reading, creating, updating, and structuring notes in the user's personal Obsidian vault.

---

## 1. Vault Location & Structure

- **Vault Root:** `/home/iivanovw7/Sync/Documents/Vault`
- **Methodology:** The vault follows the **PARA method**:
  - `100 Projects/` — Active projects, tasks, tickets, and deliverables with deadlines.
  - `200 Areas/` — Long-term responsibilities, health, personal domains.
  - `300 Resources/` — Learning materials, topics of interest, documentation, cheat sheets (e.g., `Portugal/`, `Development/`, `Personal/`, `AI/`).
  - `400 Archives/` — Completed or inactive notes.
  - `Attachments/` — Images, PDFs, and embedded media (e.g., `laptop-editing-header.webp`).
  - `Templates/` — Templater note templates (`Note.md`, `Contents.md`).

---

## 2. Core Mandate: Folder Hub Note / Graph View Maintenance

> **CRITICAL RULE:**
> Every directory in the vault contains an index file named **identically to its folder**: `<path>/<Folder_Name>/<Folder_Name>.md`.
> Examples:
> - `300 Resources/Portugal/Portuguese/Portuguese.md`
> - `300 Resources/Portugal/Portugal.md`
> - `300 Resources/AI/AI.md`
>
> This file contains relevant tags and wikilinks (`- [[Document Name]]`) to all notes and subfolders within that directory. This structure powers the Obsidian knowledge graph/chart view.

### Whenever modifying the vault:
1. **On Creating a Note:**
   - Locate the parent folder's `<Folder_Name>.md`.
   - Add `- [[New Note Name]]` to the list of links (keep the list clean and alphabetically sorted).
2. **On Deleting a Note:**
   - Locate the parent folder's `<Folder_Name>.md`.
   - Remove the link `- [[Deleted Note Name]]`.
3. **On Renaming or Moving a Note:**
   - Update the link in the old folder's `<Folder_Name>.md` (remove) and the new folder's `<Folder_Name>.md` (add).
   - Update any incoming wikilinks across other notes.
4. **On Creating a Subfolder:**
   - Create `<New_Folder>/<New_Folder>.md` with relevant tags (`#tag1 #tag2`) and links to its contents.
   - Add `- [[New_Folder]]` into the parent folder's `<Parent_Folder>.md`.
5. **On Updating an Existing Note:**
   - Verify that the note is linked inside `<Folder_Name>.md`. If it was missing, add it.

---

## 3. Note Formatting Standards

Every standard note must strictly adhere to the vault's template conventions:

### Frontmatter (YAML)
```yaml
---
template: note
date: YYYY-MM-DD
time: HH:mm
tags:
  - topic
  - subtopic
---
```

### Banner Header
Immediately below the YAML frontmatter, include the standard vault header:
```markdown
![[laptop-editing-header.webp]]
```

### Body Content
- Use clean GitHub-flavored Markdown.
- Wikilinks: `[[Note Name]]` or `[[Note Name|Display Label]]`.
- Callouts: Use standard Obsidian callouts (`> [!NOTE]`, `> [!TIP]`, `> [!WARNING]`, `> [!INFO]`).
- Checklists: Format tasks compatible with `obsidian-tasks-plugin` (`- [ ] Task text 📅 YYYY-MM-DD`).

### Footer Section
Every note must end with an internal links section:
```markdown
---
## Internal Links
[[Related Note]]
[[Parent Hub Note]]
YYYY-MM-DD
```

---

## 4. Workflows

### Creating a New Note
1. Determine the appropriate PARA directory (usually under `300 Resources/<Category>/...` or `100 Projects/...`).
2. Generate the note content following Frontmatter, Banner, Body, and Internal Links conventions.
3. Write the file: `<Directory>/<Note Title>.md`.
4. Immediately update `<Directory>/<Directory_Name>.md` to include `- [[<Note Title>]]`.

### Updating an Existing Note
1. Use `read_file` or `grep_search` to target the exact section.
2. Apply surgical updates with `replace` (or `write_file` if restructuring).
3. Preserve the frontmatter, image banner, and `## Internal Links`.
4. Ensure `<Directory_Name>.md` contains the link.

### Searching the Vault
- Use `glob` with directory scope `/home/iivanovw7/Sync/Documents/Vault` to quickly find paths.
- Use `grep_search` to search within note bodies, tags, or links.

---

## 5. Safety & System Integrity
- **Do not modify `.obsidian/` configuration files or plugin code** unless explicitly requested by the user.
- **Do not stage or commit git changes** unless instructed by the user.
