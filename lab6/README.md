## Lab 6

Сначала необходимо заполнить переменные в `packer/build.pkr.hcl`

```
locals {
  yc_token  = ""
  folder_id = ""
  subnet_id = ""
  yc_zone   = ""
}
```

Далее создаем образ:

```bash
cd packer
packer build build.pkr.hcl
```

Создаем виртуальную машину:

```bash
yc compute instance create \
  --name flaskapp \
  --zone ru-central1-a \
  --preemptible \
  --core-fraction 20 \
  --memory 2 \
  --cores 2 \
  --create-boot-disk image-id=<image_id>,type=network-hdd,size=20 \
  --network-interface subnet-id=<subnet_id>,nat-ip-version=ipv4 \
  --ssh-key <путь к .pub>
```

После создания, перейдя по публичному адресу, увидим следующиее:
![](images/image.png)
