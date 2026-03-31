namespace JagganathMotors;

/// <summary>
/// Application-wide configuration helpers.
/// Mirrors TotalTimePay's AppConfig.cs pattern.
/// </summary>
public static class AppConfig
{
    public static string? ConnectionString { get; set; }
    public static string? JwtKey { get; set; }
    public static string? JwtIssuer { get; set; }
    public static string? JwtAudience { get; set; }
    public static string? EmailHost { get; set; }
    public static int EmailPort { get; set; }
    public static string? EmailUserName { get; set; }
    public static string? EmailPassword { get; set; }
    public static string? FirebaseServerKey { get; set; }
    public static string? StorageBasePath { get; set; }
}
