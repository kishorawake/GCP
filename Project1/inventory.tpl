[gcp_instances]
# Instances are managed by MIG; use dynamic inventory or LB IP
# For direct access, use GCP dynamic inventory plugin
# Example: lb ansible_host=${lb_ip} ansible_user=ubuntu ansible_ssh_private_key_file=~/.ssh/id_rsa

[gcp_instances:vars]
ansible_python_interpreter=/usr/bin/python3
lb_ip=${lb_ip}