#!/bin/bash
# تعداد کانتینرهای running
RUNNING=$(docker ps -q | wc -l)

# تعداد کل کانتینرها
TOTAL=$(docker ps -aq | wc -l)

# تعداد exited
EXITED=$((TOTAL - RUNNING))

echo "# HELP docker_containers_running_real Number of actually running containers"
echo "# TYPE docker_containers_running_real gauge"
echo "docker_containers_running_real $RUNNING"

echo "# HELP docker_containers_exited_real Number of exited containers"
echo "# TYPE docker_containers_exited_real gauge"
echo "docker_containers_exited_real $EXITED"

echo "# HELP docker_containers_total_real Total number of containers"
echo "# TYPE docker_containers_total_real gauge"
echo "docker_containers_total_real $TOTAL"
