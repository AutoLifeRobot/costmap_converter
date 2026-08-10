{
  lib,
  buildRosPackage,
  ament-cmake,
  ament-lint-common,
  builtin-interfaces,
  geometry-msgs,
  rosidl-default-generators,
  rosidl-default-runtime,
  std-msgs,
}:
buildRosPackage {
  pname = "ros-jazzy-costmap-converter-msgs";
  version = "0.1.2";

  src = lib.cleanSource ../costmap_converter_msgs;

  buildType = "ament_cmake";
  buildInputs = [
    ament-cmake
    rosidl-default-generators
  ];
  nativeBuildInputs = [
    ament-cmake
    rosidl-default-generators
  ];
  propagatedBuildInputs = [
    builtin-interfaces
    geometry-msgs
    rosidl-default-runtime
    std-msgs
  ];
  checkInputs = [ ament-lint-common ];
  doCheck = true;

  meta = {
    description = "ROS 2 messages for costmap conversion";
    license = lib.licenses.bsd3;
    platforms = lib.platforms.linux;
  };
}
