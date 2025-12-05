# lab 8

Первым делом в variables.tf кладем `folder_id` и `cloud_id`:

Далее `export YC_TOKEN=$(yc iam create-token)` и:

```terraform
terraform init
terraform apply
```

После создания всех ресурсов посмотрим на доступы для объектного хранилища:
```
ACCESS_KEY=$(terraform output -raw sa_static_access_key_id)
SECRET_KEY=$(terraform output -raw sa_static_secret_key)
BUCKET=$(terraform output -raw bucket_name)
echo $ACCESS_KEY $SECRET_KEY $BUCKET
```

![](images/image1.png)

Подключимся к ВМ для проверки работоспособности:
```terraform
ssh ubuntu@$(terraform output -raw vm_external_ip)
```

Можно проверить переменные окружения:
```
sudo cat /etc/app.env
```

Проверим что в postgres создалась база `appdb`:
```
sudo apt update && sudo apt install -y postgresql-client

export $(sudo cat /etc/app.env | xargs)
psql "host=$DB_HOST port=$DB_PORT dbname=$DB_NAME user=$DB_USER password=$DB_PASSWORD" -c "\l"
```

![](images/image2.png)

Проверим наличие бакета
```
sudo apt install awscli

aws configure set aws_access_key_id <access_key_id>
aws configure set aws_secret_access_key <secret_access_key>

aws s3 ls s3://$BUCKET --endpoint-url=https://storage.yandexcloud.net
```

![](images/image3.png)
