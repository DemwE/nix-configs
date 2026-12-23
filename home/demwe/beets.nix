{ config, pkgs, ... }:

{
  programs.beets = {
    enable = true;

    package = pkgs.unstable.beets;

    settings = {
      directory = "~/Music";
      library = "~/Music/library.db";
      art_filename = "cover";

      import = {
        move = true;
        write = true;
        autotag = true;
        resume = "ask";
        languages = [
          "en"
          "ja"
        ];
      };

      # List all plugins you want to use here
      plugins = [
        "musicbrainz"
        "discogs"
        "spotify"
        "fetchart"
        "embedart"
        "info"
        "mbsync"
        "scrub"
        "zero"
        "inline"
      ];

      # --- TAG MANAGEMENT ---
      scrub = {
        auto = true;
      };

      zero = {
        auto = true;
        fields = [
          "comments"
          "encoder"
          "media"
          "label"
          "catalognum"
          "catalognums"
          "script"
          "language"
          "languages"
          "country"
          "asin"
          "isrc"
          "barcode"
        ];
      };

      spotify = {
        mode = "list";
        tiebreak = "popularity";
        data_source_mismatch_penalty = 0.1;
        search_limit = 10;
      };

      discogs = {
        data_source_mismatch_penalty = 0.2;
        search_limit = 10;
      };

      musicbrainz = {
        data_source_mismatch_penalty = 0.0;
        search_limit = 10;
      };

      match = {
        preferred = {
          countries = [
            "XW"
            "US"
            "GB"
            "XE"
            "EU"
          ];
        };
      };

      # --- ARTWORK ---
      fetchart = {
        auto = true;
        store_source = true;
        high_resolution = true;
        maxwidth = 2400;
        minwidth = 600;
        sources = [
          "filesystem"
          "itunes"
          "coverart"
          "cover_art_url"
          "spotify"
          "amazon"
        ];
      };

      embedart = {
        auto = true;
        ifempty = false;
        remove_art_file = true;
      };

      # --- DIRECTORY STRUCTURE ---
      item_fields = {
        multidisc = "1 if disctotal > 1 else 0";
      };

      paths = {
        default = "$albumartist - $album ($year)%aunique{}/%if{$multidisc,Disc $disc/}$track - $title";
        comp = "Compilations/$album ($year)%aunique{}/%if{$multidisc,Disc $disc/}$track - $artist - $title";
        singleton = "Non-Album/$artist - $title%sunique{}";
      };

      # --- DATA HANDLING ---
      original_date = false;

      ui = {
        color = true;
      };
    };
  };
}
