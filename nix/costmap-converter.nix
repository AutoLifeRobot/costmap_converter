{
  lib,
  buildRosPackage,
  ament-cmake,
  ament-cmake-gtest,
  class-loader,
  costmap-converter-msgs,
  cv-bridge,
  eigen,
  geometry-msgs,
  nav-msgs,
  nav2-costmap-2d,
  opencv,
  pluginlib,
  rclcpp,
  rclcpp-lifecycle,
  tf2,
  tf2-geometry-msgs,
  tf2-ros,
  visualization-msgs,
}:
buildRosPackage {
  pname = "ros-jazzy-costmap-converter";
  version = "0.1.2";

  src = lib.cleanSource ../costmap_converter;

  buildType = "ament_cmake";
  buildInputs = [
    ament-cmake
    eigen
    opencv
  ];
  nativeBuildInputs = [ ament-cmake ];
  propagatedBuildInputs = [
    class-loader
    costmap-converter-msgs
    cv-bridge
    geometry-msgs
    nav-msgs
    nav2-costmap-2d
    pluginlib
    rclcpp
    rclcpp-lifecycle
    tf2
    tf2-geometry-msgs
    tf2-ros
    visualization-msgs
  ];
  checkInputs = [ ament-cmake-gtest ];
  doCheck = true;
  preCheck = ''
    export LD_LIBRARY_PATH="$PWD''${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
  '';

  meta = {
    description = "ROS 2 plugins that convert occupied costmap cells to geometric primitives";
    # Most of the package is BSD-3-Clause; the bundled MultitargetTracker
    # implementation is GPL-3.0-only (see the repository README).
    license = with lib.licenses; [
      bsd3
      gpl3Only
    ];
    platforms = lib.platforms.linux;
  };
}
