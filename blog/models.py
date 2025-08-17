from django.db import models

# Create your models here.


class BlogPost(models.Model):

    title = models.CharField(max_length=300)
    short_description = models.CharField(max_length=600)


    def __str__(self):
        return self.title