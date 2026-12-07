extends RefCounted
## v0.72.1 · CodexAI. Creation credits and verbatim third-party license notices.
const FILES := [
	"PROJECT-CREDITS.txt", "README.txt", "SOUND-SOURCES.txt",
	"OFL-ShadepiPixel-Jersey10.txt", "OFL-Silkscreen.txt", "CC0-1.0.txt",
	"GODOT-LICENSE.txt", "GODOT-COPYRIGHT.txt"
]
const TITLES := ["Mitwirkende", "Schriften & Ton", "Engine & Bibliotheken"]

static func read_notice(filename: String) -> String:
	return FileAccess.get_file_as_string("res://legal/" + filename)

static func section(index: int) -> String:
	if index == 0:
		return read_notice(FILES[0])
	if index == 1:
		var result := ""
		for filename in FILES.slice(1, 6):
			result += filename + "\n\n" + read_notice(filename) + "\n\n"
		return result
	var result := Engine.get_license_text() + "\n\n"
	for component in Engine.get_copyright_info():
		result += str(component.get("name", "")) + "\n"
		for part in component.get("parts", []):
			result += str(part.get("license", "")) + "\n"
			for author in part.get("copyright", []): result += str(author) + "\n"
			for file in part.get("files", []): result += str(file) + "\n"
			result += "\n"
	var licenses := Engine.get_license_info()
	var names := licenses.keys()
	names.sort()
	for name in names: result += str(name) + "\n\n" + str(licenses[name]) + "\n\n"
	for filename in FILES.slice(6): result += filename + "\n\n" + read_notice(filename) + "\n\n"
	return result
