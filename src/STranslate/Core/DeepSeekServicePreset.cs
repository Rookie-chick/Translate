using STranslate.Plugin;

namespace STranslate.Core;

internal sealed class DeepSeekServicePreset : PluginMetaData
{
    internal const string OpenAIPluginId = "76b14a8d707041c891a2dcd2f74be9c1";

    internal DeepSeekServicePreset(PluginMetaData openAIPlugin)
    {
        OpenAIPlugin = openAIPlugin;
        Name = "DeepSeek";
        IconPath = openAIPlugin.IconPath;
        IsPrePlugin = openAIPlugin.IsPrePlugin;
    }

    internal PluginMetaData OpenAIPlugin { get; }
}
