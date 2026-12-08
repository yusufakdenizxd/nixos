{ pkgs, ... }:

{
  home.packages = with pkgs; [
    noctalia
    brightnessctl
    wireplumber
    pulseaudio
  ];

  xdg.configFile."noctalia/settings.toml".text = ''
    [bar]
    center = [ "clock" ]
    floating = false
    height = 38
    left = [ "launcher", "workspaces" ]
    position = "top"
    right = [ "network", "bluetooth", "audio", "battery", "controlCenter" ]

        [bar.default]
        concave_edge_corners = false
        font_family = "CaskaydiaCove Nerd Font"
        font_weight = 700
        margin_ends = 0
        padding = 8
        position = "bottom"
        radius = 0
        shadow = false
        start = [ "workspaces" ]
        thickness = 30

    [desktopWidgets]
    enabled = false

    [desktop_widgets]
    enabled = false

    [dock]
    enabled = false

    [general]
    animationSpeed = 1.5
    colorScheme = "Gruvbox"
    enableAnimations = true
    enableBlur = false

    [lockscreen_widgets]
    enabled = false
    schema_version = 2
    widget_order = [ "lockscreen-login-box@eDP-1" ]

        [lockscreen_widgets.grid]
        cell_size = 16
        major_interval = 4
        visible = true

        [lockscreen_widgets.widget."lockscreen-login-box@eDP-1"]
        box_height = 196.0
        box_width = 810.0
        cx = 960.0
        cy = 898.0
        output = "eDP-1"
        placement_height = 1080.0
        placement_width = 1920.0
        rotation = 0.0
        type = "login_box"

            [lockscreen_widgets.widget."lockscreen-login-box@eDP-1".settings]
            background_color = "surface_variant"
            background_opacity = 0.88
            background_radius = 12.0
            center_password_text = false
            input_opacity = 1.0
            input_radius = 6.0
            layout = "regular"
            show_caps_lock = true
            show_keyboard_layout = true
            show_login_button = true
            show_media = true
            show_session_buttons = true
            show_unlock_hint = true
            show_weather = true

    [shell]
    font_family = "CaskaydiaCove NF"

    [theme]
    builtin = "Gruvbox"
    community_palette = "Oxocarbon"
    mode = "dark"
    source = "builtin"
    wallpaper_scheme = "m3-content"

    [wallpaper]
    enabled = true

        [wallpaper.default]
        path = "/home/akdeniz/Pictures/wallpaper/gruvbox/Tranquility.png"

    [widget.media]
    enabled = false

    [widget.workspaces]
    active_pill_size = 1.0
    style = "minimal"
  '';
}
