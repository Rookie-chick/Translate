namespace STranslate.Plugin;

/// <summary>
/// 支持为新建服务应用预设配置的插件。
/// </summary>
public interface IServicePresetPlugin
{
    /// <summary>
    /// 为已初始化的新服务应用并保存预设配置。
    /// </summary>
    void ApplyServicePreset(string name);
}
