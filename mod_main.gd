extends Node

const GODOTMODDING_EXAMPLEMOD_DIR := "nachos-CustomLoadingTitle"
const GODOTMODDING_EXAMPLEMOD_LOG_NAME := "nachos-CustomLoadingTitle:Main"

var mod_dir_path := ""
var extensions_dir_path := ""
var translations_dir_path := ""

func _init() -> void:
    mod_dir_path = ModLoaderMod.get_unpacked_dir().path_join(GODOTMODDING_EXAMPLEMOD_DIR)

    # Add extensions
    install_script_extensions()

    # Add translations
    add_translations()


func install_script_extensions() -> void:
    extensions_dir_path = mod_dir_path.path_join("extensions")
    # ModLoaderMod.install_script_extension(extensions_dir_path.path_join(...))


func add_translations() -> void:
    translations_dir_path = mod_dir_path.path_join("translations")
    # ModLoaderMod.add_translation(translations_dir_path.path_join(...))


func _ready() -> void:
    ModLoaderLog.info("Custom Loading Title mod ready!", GODOTMODDING_EXAMPLEMOD_LOG_NAME)

    # Wait a couple frames so the game's UI loads
    await get_tree().process_frame
    await get_tree().process_frame

    change_boot_label()


func change_boot_label() -> void:
    var label = get_tree().root.get_node_or_null("Boot/LogoContainer/Name")

    if label != null:
        label.text = "Nachos Custom Title Mod"
        ModLoaderLog.info("Boot title successfully changed.", GODOTMODDING_EXAMPLEMOD_LOG_NAME)
    else:
        ModLoaderLog.warning("Boot/LogoContainer/Name not found.", GODOTMODDING_EXAMPLEMOD_LOG_NAME)
