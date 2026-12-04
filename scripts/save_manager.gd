class_name SaveManager
extends RefCounted

const SAVE_PATH := "user://wild_frontiers_save.json"

static func save_game(data: Dictionary) -> bool:
	var serialized := JSON.stringify(data, "	")
	if serialized.is_empty():
		push_warning("Os dados do save não puderam ser serializados.")
		return false
	var file := FileAccess.open(SAVE_PATH, FileAccess.WRITE)
	if file == null:
		push_warning("Não foi possível abrir o arquivo de salvamento: %s" % error_string(FileAccess.get_open_error()))
		return false
	file.store_string(serialized)
	file.flush()
	var write_error := file.get_error()
	file.close()
	if write_error != OK:
		push_warning("Falha ao gravar o arquivo de salvamento: %s" % error_string(write_error))
		return false
	return true

static func load_game() -> Dictionary:
	if not FileAccess.file_exists(SAVE_PATH):
		return {}
	var file := FileAccess.open(SAVE_PATH, FileAccess.READ)
	if file == null:
		push_warning("Não foi possível ler o arquivo de salvamento.")
		return {}
	var raw_text := file.get_as_text()
	file.close()
	var parsed: Variant = JSON.parse_string(raw_text)
	if parsed is Dictionary:
		return parsed
	push_warning("O arquivo de salvamento está inválido e foi ignorado.")
	return {}
