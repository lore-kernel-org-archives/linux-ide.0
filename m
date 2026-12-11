Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989240;
	b=Dtu2rIGAt61o7UkL+Wl3gFQQtVx3Zc+sM5YdwnLcrH0mvdjdoWsrjvjKU5sROs+1JtoP
	 W5FnHqtZXwpzURepi5ed/QxCnmXgW8l0GaLq7okVmBcjxqbm/J+Sy+3uR7+xpyIRiTHgo
	 K6lRJvhdmHRSJp2J6Paw8+OaUh0xc18x9Z4T10pNijd2L4iQwNh8OwqhDLeeqSfTAmwsA
	 7nfh0UIyp0KNR2IbS15cyN4F+BW99tRelR4Fhz5VklSGzZniYKDT5rCduKDr+nsUzpCh7
	 o9CDiYI4efmb9BaKdtGoYACii1YrMf4PfU9HY71ShuQ0JCLs5YvvYA+gqV/qVG0PXkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989240;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Ce3uLX7dOS9FOnom/ul2UUIFL8K7wTrMLGhkk6MhOWc=;
	b=pKTFmf7xHwO6PLMiboLiT4lM/FeGcBgSiL7zOs5gTVdbyeSjssL0iD3eUqUBRTGn/W4j
	 3wtk4NSdnoE08UA37DyG8CaNxtvGB+Sj+DNB1y89O7WNvlXFq7l/uPWhtz2/RLCco2+U0
	 jSDizVKROD7Sw71PQcWfvfR7HfqrzM1PDTHBI5PlpoM4yumpO2yqx7u/+dadBYyNmvEd2
	 vfKVEju9nZHAsd4Ri3mtiHY8ec7+pQPsCpdi6q22Z4vzwogokFAsNizUUglo8jPetpsEu
	 P/shNw13DE8TY196nRgaH01jXv8QZLEKt9R4tyWvpl0eh2Nota9ivlTAhPfdTDSaRHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OGIKaxVZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB220606A325;
	Fri, 11 Dec 2026 11:40:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OGIKaxVZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 237511F00A1F;
	Fri, 11 Dec 2026 11:40:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796989239;
	bh=Ce3uLX7dOS9FOnom/ul2UUIFL8K7wTrMLGhkk6MhOWc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OGIKaxVZgKopKxbDT5WlIzR1hzoBx9dU7d2i1zjm6qxe5qEH+SA14DuK42fAB6Pzj
	 B9auWinBBVt4jEkYiW8blHowYxgzl97MbsWwR9wP/lKAiAxxg1bpoVOH0af/n/ePFK
	 b6qPZV1dmZzKVwZEXNw/PrZF6QL/0y4AtVBQMxIMQaFuQ79TJUvcACZ8Q+vAVOTfwB
	 YmEgWDjQBLnAyNMi4n2fW7Q+wUoZoN8nLpzVu76MEeE9muatUJWiVeUYOtITND1ti0
	 z2GcZ0bssllT5x/O98Neerv5i1tQiIWfBp1OyusURMqrC6uV5Ze3mdXqQdpW0b0DX7
	 XOF9eMxuB5eTw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	"Grant R. Guenther" <grant@torque.net>,
	Hannes Reinecke <hare@suse.de>,
	Jens Axboe <axboe@kernel.dk>,
	Ondrej Zary <linux@zary.sk>,
	linux-ide@vger.kernel.org
Subject: [PATCH 7/9] ata: pata_parport: Suppress sysfs bind and unbind attributes
Date: Fri, 11 Dec 2026 11:40:18 +0000
Message-ID: <20261211114020.3542807-8-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211114020.3542807-1-lee@kernel.org>
References: <20261211114020.3542807-1-lee@kernel.org>
X-Mailing-List: linux-ide@vger.kernel.org
List-Id: <linux-ide.vger.kernel.org>
List-Post: <mailto:linux-ide@vger.kernel.org>
List-Help: <mailto:linux-ide+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ide+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ide+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ide+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

pata_parport manually binds devices on a bus without probe or remove
callbacks.  Because protocol drivers do not set suppress_bind_attrs,
writing to sysfs unbind triggers device_unbind_cleanup(), clearing
dev->driver_data and causing a NULL pointer dereference when the device
or port is later removed.

Set pr->driver.suppress_bind_attrs = true before registering protocol
drivers.

Fixes: 246a1c4c6b7f ("ata: pata_parport: add driver (PARIDE replacement)")
Closes: https://sashiko.dev/#/bug/linux-29f8f6f1-5df3-4867-9a00-d0348703225d
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
Cc: Damien Le Moal <dlemoal@kernel.org>
Cc: Niklas Cassel <cassel@kernel.org>
Cc: "Grant R. Guenther" <grant@torque.net>
Cc: Hannes Reinecke <hare@suse.de>
Cc: Jens Axboe <axboe@kernel.dk>
Cc: Ondrej Zary <linux@zary.sk>
Cc: linux-ide@vger.kernel.org

 drivers/ata/pata_parport/pata_parport.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/ata/pata_parport/pata_parport.c b/drivers/ata/pata_parport/pata_parport.c
index b5703f33c66d..09e1e5522e15 100644
--- a/drivers/ata/pata_parport/pata_parport.c
+++ b/drivers/ata/pata_parport/pata_parport.c
@@ -586,6 +586,7 @@ int pata_parport_register_driver(struct pi_protocol *pr)
 
 	pr->driver.bus = &pata_parport_bus_type;
 	pr->driver.name = pr->name;
+	pr->driver.suppress_bind_attrs = true;
 	error = driver_register(&pr->driver);
 	if (error)
 		return error;
-- 
2.56.1.987.g2ec0ab4260-goog

