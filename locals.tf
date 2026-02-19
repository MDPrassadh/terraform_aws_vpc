locals { # local block to define local variables that can be used within the module.
  resource_name = "${var.project_name}-${var.environment}"
  az_names = slice(data.aws_availability_zones.available.names, 0, 2)
  # This Operation is used to create a unique name for the resources by combining the project name and environment variables. 
  # interpolate = means to combine or merge the values of project_name and environment into a single string.
       # to get the first 2 availability zones from the list of available availability zones in the region using the slice function.
}