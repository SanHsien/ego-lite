using System;
using System.Diagnostics;
using System.IO;
using System.Linq;
using System.Security.Cryptography;
using System.Text;
using System.Reflection;

[assembly: AssemblyProduct("SanHsien ego-lite SDK router")]
internal static class Router {
    // Arguments are passed directly to CreateProcess, never through cmd.exe.
    static string Quote(string value) {
        var result = new StringBuilder("\"");
        int slashes = 0;
        foreach (char c in value) {
            if (c == '\\') { ++slashes; continue; }
            result.Append('\\', c == '"' ? 2 * slashes + 1 : slashes);
            result.Append(c);
            slashes = 0;
        }
        return result.Append('\\', 2 * slashes).Append('"').ToString();
    }

    static int Main(string[] args) {
        try {
            string vendor = Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.UserProfile),
                @".local\share\ego\active_version_dir\ego-browser.exe");
            string bin = AppDomain.CurrentDomain.BaseDirectory;
            string sdk = Path.Combine(bin, "ego-lite-sdk", Release.Hash, "index.js");
            bool status = args.Length == 1 && args[0] == "--fork-status";
            if (!File.Exists(vendor)) throw new FileNotFoundException("Missing installed ego lite CLI", vendor);
            if (status || (args.Length > 0 && args[0] == "nodejs" &&
                !args.Any(a => a == "--sdk-path" || a.StartsWith("--sdk-path=", StringComparison.Ordinal)))) {
                using (var sha = SHA256.Create())
                using (var stream = File.OpenRead(sdk)) {
                    string actual = BitConverter.ToString(sha.ComputeHash(stream)).Replace("-", "");
                    if (actual != Release.Hash) throw new InvalidDataException("SDK checksum mismatch");
                }
                if (status) { Console.WriteLine(sdk); return 0; }
                args = new[] { "nodejs", "--sdk-path", sdk }.Concat(args.Skip(1)).ToArray();
            }
            var info = new ProcessStartInfo(vendor, string.Join(" ", args.Select(Quote)));
            info.UseShellExecute = false;
            using (var child = Process.Start(info)) { child.WaitForExit(); return child.ExitCode; }
        } catch (Exception e) { Console.Error.WriteLine(e.Message); return 1; }
    }
}
