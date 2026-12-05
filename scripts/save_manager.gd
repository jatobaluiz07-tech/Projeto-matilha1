class_name SaveManager
extends RefCounted

const SAVE_PATH := "user://wild_frontiers_save.json"
const TEMP_PATH := "user://wild_frontiers_save.json.tmp"
const BACKUP_PATH := "user://wild_frontiers_save.json.bak"

static func save_game(data: Dictionary) -> bool:
	var serialized: String = JSON.stringify(data, "	")
	if serialized.is_empty():
		push_warning("Os dados do save não puderam ser serializados.")
		return false

	var temporary_file := FileAccess.open(TEMP_PATH, FileAccess.WRITE)
	if temporary_file == null:
		push_warning("Não foi possível criar o arquivo temporário de salvamento: %s" % error_string(FileAccess.get_open_error()))
		return false
	temporary_file.store_string(serialized)
	temporary_file.flush()
	var write_error: int = temporary_file.get_error()
	temporary_file.close()
	if write_error != OK:
		_remove_file_if_present(TEMP_PATH)
		push_warning("Falha ao gravar o arquivo temporário: %s" % error_string(write_error))
		return false

	var had_primary_save: bool = FileAccess.file_exists(SAVE_PATH)
	var primary_is_valid := false
	var backup_is_valid := false
	if had_primary_save:
		primary_is_valid = _read_dictionary(SAVE_PATH) is Dictionary
	if FileAccess.file_exists(BACKUP_PATH):
		backup_is_valid = _read_dictionary(BACKUP_PATH) is Dictionary

	if had_primary_save:
		if primary_is_valid or not backup_is_valid:
			if FileAccess.file_exists(BACKUP_PATH):
				var remove_error: int = DirAccess.remove_absolute(ProjectSettings.globalize_path(BACKUP_PATH))
				if remove_error != OK:
					_remove_file_if_present(TEMP_PATH)
					push_warning("Não foi possível substituir o backup anterior: %s" % error_string(remove_error))
					return false
			var backup_error: int = DirAccess.rename_absolute(
				ProjectSettings.globalize_path(SAVE_PATH),
				ProjectSettings.globalize_path(BACKUP_PATH)
			)
			if backup_error != OK:
				_remove_file_if_present(TEMP_PATH)
				push_warning("Não foi possível proteger o save anterior: %s" % error_string(backup_error))
				return false
		else:
			# Preserve a known-good backup instead of replacing it with a corrupt primary file.
			var remove_primary_error: int = DirAccess.remove_absolute(ProjectSettings.globalize_path(SAVE_PATH))
			if remove_primary_error != OK:
				_remove_file_if_present(TEMP_PATH)
				push_warning("Não foi possível substituir o save principal inválido: %s" % error_string(remove_primary_error))
				return false

	var promote_error: int = DirAccess.rename_absolute(
		ProjectSettings.globalize_path(TEMP_PATH),
		ProjectSettings.globalize_path(SAVE_PATH)
	)
	if promote_error != OK:
		if had_primary_save and FileAccess.file_exists(BACKUP_PATH) and not FileAccess.file_exists(SAVE_PATH):
			var restore_error: int = DirAccess.rename_absolute(
				ProjectSettings.globalize_path(BACKUP_PATH),
				ProjectSettings.globalize_path(SAVE_PATH)
			)
			if restore_error != OK:
				push_warning("O novo save falhou e o backup não pôde ser restaurado: %s" % error_string(restore_error))
		_remove_file_if_present(TEMP_PATH)
		push_warning("Não foi possível finalizar o salvamento: %s" % error_string(promote_error))
		return false

	return true

static func load_game() -> Dictionary:
	var primary_data: Variant = _read_dictionary(SAVE_PATH)
	if primary_data is Dictionary:
		return primary_data

	var backup_data: Variant = _read_dictionary(BACKUP_PATH)
	if backup_data is Dictionary:
		push_warning("O save principal está indisponível. O backup anterior será carregado.")
		return backup_data
	return {}

static func _read_dictionary(path: String) -> Variant:
	if not FileAccess.file_exists(path):
		return null
	var file := FileAccess.open(path, FileAccess.READ)
	if file == null:
		push_warning("Não foi possível abrir um arquivo de salvamento: %s" % path)
		return null
	var raw_text: String = file.get_as_text()
	file.close()
	var parsed: Variant = JSON.parse_string(raw_text)
	if parsed is Dictionary:
		return parsed
	push_warning("Um arquivo de salvamento está inválido: %s" % path)
	return null

static func _remove_file_if_present(path: String) -> bool:
	if not FileAccess.file_exists(path):
		return true
	var remove_error: int = DirAccess.remove_absolute(ProjectSettings.globalize_path(path))
	if remove_error != OK:
		push_warning("Não foi possível remover um arquivo temporário: %s" % error_string(remove_error))
		return false
	return true
