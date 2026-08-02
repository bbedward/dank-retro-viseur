import QtQuick
import qs.Common
import qs.Modules.Plugins
import qs.Widgets

PluginSettings {
    id: root

    pluginId: "retroViseur"

    StyledText {
        width: parent.width
        text: "Paramètres Retro Viseur"
        font.pixelSize: Theme.fontSizeLarge
        font.weight: Font.Bold
        color: Theme.surfaceText
    }

    SliderSetting {
        settingKey: "popupWidth"
        label: "Largeur du popup"
        description: "Taille du rétroviseur en pixels"
        minimum: 200
        maximum: 560
        defaultValue: 300
        unit: "px"
    }

    ToggleSetting {
        settingKey: "mirror"
        label: "Effet miroir"
        description: "Inverse l'image horizontalement, comme un vrai rétroviseur"
        defaultValue: true
    }
}
