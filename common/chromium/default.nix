{
  programs.chromium = {
    enable = true;
    extensions = [
      "eimadpbcbfnmbkopoojfekhnkhdbieeh" # Dark Reader
      "nngceckbapebfimnlniiiahkandclblb" # Bitwarden
    ];
    # https://chromeenterprise.google/policies/
    extraOpts = {
      "AIModeSettings" = 1;
      "BackgroundModeEnabled" = false;
      "BrowserSignin" = 0;
      "DefaultBrowserSettingEnabled" = false;
      "EnableMediaRouter" = false;
      "PasswordManagerEnabled" = false;
      "PromotionsEnabled" = false;
      "PromptForDownloadLocation" = false;
      "ShowHomeButton" = false;
      "SyncDisabled" = true;

      # extraOptsRecommended
      "BookmarkBarEnabled" = false;
      "HomepageIsNewTabPage" = true;
      "RestoreOnStartup" = 1;
    };
  };
}
