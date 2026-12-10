using System.Reflection;
using System.Runtime.InteropServices;
using System.Runtime.CompilerServices;

#if DEBUG

[assembly: AssemblyConfiguration("Debug")]
[assembly: AssemblyDescription("Debug build, https://github.com/STranslate/STranslate")]
#else
[assembly: AssemblyConfiguration("Release")]
[assembly: AssemblyDescription("Release build, https://github.com/STranslate/STranslate")]
#endif

[assembly: AssemblyCompany("STranslate")]
[assembly: AssemblyProduct("STranslate")]
[assembly: AssemblyCopyright("The MIT License (MIT)")]
[assembly: AssemblyTrademark("")]
[assembly: AssemblyCulture("")]
[assembly: ComVisible(false)]
#if STRANSLATE_LITE
[assembly: AssemblyVersion("2.0.12.0")]
[assembly: AssemblyFileVersion("2.0.12.0")]
[assembly: AssemblyInformationalVersion("2.0.12-lite")]
#else
[assembly: AssemblyVersion("1.0.0")]
[assembly: AssemblyFileVersion("1.0.0")]
[assembly: AssemblyInformationalVersion("1.0.0")]
#endif
[assembly: InternalsVisibleTo("STranslate.Tests")]
