terraform {
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5"
    }
  }
}

resource "local_file" "accueil" {
  filename = "${path.module}/message.txt"
  content  = "Bienvenue à bord de ce bus"
}

moved {
  from = local_file.message # l'ancienne adresse, celle du state
  to   = local_file.accueil # la nouvelle adresse, celle du code
}
