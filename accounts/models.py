from django.contrib.auth.models import AbstractUser


class User(AbstractUser):
    """SICA user. Roles and Google Workspace fields are added by their own cards."""
