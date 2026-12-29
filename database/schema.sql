-- Execute dentro do banco MySQL criado na hospedagem.
CREATE TABLE IF NOT EXISTS settings (id INT PRIMARY KEY, data JSON NOT NULL);
INSERT IGNORE INTO settings VALUES (1, JSON_OBJECT('name','Arena Tigre','logo','','hero','','headline','Sua quadra, seu jogo, nosso espaço!','about','Conheça nossas quadras.','address','','city','Uberaba, MG','phone','','email','','map','','color','#e50914','open',7,'close',23));
CREATE TABLE IF NOT EXISTS courts (id INT AUTO_INCREMENT PRIMARY KEY, name VARCHAR(120) NOT NULL, modality VARCHAR(80) NOT NULL, description TEXT, image VARCHAR(500), price DECIMAL(10,2) NOT NULL, capacity INT NOT NULL DEFAULT 10, active BOOLEAN NOT NULL DEFAULT TRUE);
CREATE TABLE IF NOT EXISTS reservations (id INT AUTO_INCREMENT PRIMARY KEY, court_id INT NOT NULL, customer_name VARCHAR(120) NOT NULL, phone VARCHAR(30) NOT NULL, email VARCHAR(160) NOT NULL, day DATE NOT NULL, start_hour INT NOT NULL, hours INT NOT NULL, people INT NOT NULL, total DECIMAL(10,2) NOT NULL, notes TEXT, status ENUM('Pendente','Confirmada','Recusada','Cancelada','Bloqueado') NOT NULL DEFAULT 'Pendente', created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, FOREIGN KEY(court_id) REFERENCES courts(id));
CREATE TABLE IF NOT EXISTS gallery (id INT AUTO_INCREMENT PRIMARY KEY, image VARCHAR(500) NOT NULL, caption VARCHAR(160) DEFAULT '');
-- Exemplos de quadras: cadastre as reais pelo painel.
