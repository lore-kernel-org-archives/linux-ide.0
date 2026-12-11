Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=93.77.172.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000447;
	b=NIisWEI1ttOWFpmvSttRi+Qh5pOrw+ebkrptiCWNEfATjzcuaMRmxiq8MVpe6pmnADm4
	 g7cHjZnW2UmUC0agkIl/eAfdHUSTCBoG9S2hGSl0h4uBs27oRPjcNbgQ79bFcI0A5ZNT6
	 z3QLbCGWvKWLD5019OTVXuNRplumIN+nXrcRrAgNguzXTLAYx/GQ0O8j68Q+Awb64wszH
	 7NZRRSJaaZMJLzsb3LfxVYx4Ks2QcWi6uQ9AMCusM+jf+YR4xSWeQuZfc08xFZiHsp7b3
	 6Z4iWhIszhSLSHZSYoxZsTxKy6IpRjHTAxBYEitPG5yHgSgG3Pa4uVJIGjHADQpMtyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000447;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lXMkx3YoePcVSONb24gor6Q1kGOYuYPiHQfYUIlodqI=;
	b=bcultuus45UKVVudfurxjasR6DyNTS4h6/pAZdO0hRTcemB9T2WUCvGDLzVG0RaoZwKu
	 ju4RScoM8ACCDj52fVS2dvMYO9zKlqQeFZQAJEgxUa82njJa2EkP4rDfK2e+pCLIGqmVR
	 RgG7xEKn1HXJNQHep1++SWVlM8s1XR5frqRlhJsS20sULUnotHGIqQyOc7Tr+XRV6qYHr
	 B5lWNCwAEp1rjt/TP9n89vEzv6RxShSwnEa9jYPdl2g8BrlzbVxJckCcKuvjHN+r7owJm
	 peFL88q7biTDySirSxTwTeWEu0g6z/NMpUz0abEAVTVRaqhedaqxRCCFJ0hrIsl2FdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex.ru;
	spf=pass smtp.mailfrom=yandex.ru;
	dkim=pass header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=SjHrrMow;
	arc=none smtp.remote-ip=93.77.172.69
Received: from forward105e.mail.yandex.net (forward105e.mail.yandex.net [93.77.172.69])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71D52606A31A;
	Fri, 11 Dec 2026 14:47:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71D52606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=SjHrrMow
Received: from mail-nwsmtp-smtp-production-main-85 (mail-nwsmtp-smtp-production-main-85.yp-c.yandex.net)
	by forward105e.mail.yandex.net (postfix) with ESMTPS id 02B03C0012;
	Fri, 11 Dec 2026 17:47:16 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-85 with ESMTPSA id ClVFtSOYA4Y0-MAvEE0rm;
	Fri, 11 Dec 2026 17:47:15 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
	t=1797000435; bh=lXMkx3YoePcVSONb24gor6Q1kGOYuYPiHQfYUIlodqI=;
	h=Message-ID:Date:Cc:Subject:To:From;
	b=SjHrrMow8HjO0pkkGUq4wcBuCV5msIzm5krFFdq/acLgbR0NNVNVCdW9QElsWviNj
	 spHAa3i2KdjFHb8q9ir1qVblBH3VPE6G3aP+Fs0DS29x2J7QZcKrnEQhZsaJWb1aU2
	 V1uYp4E1ScUi5CoioAn58CzRXEQnwOWQKcY7wpEA=
Authentication-Results: mail-nwsmtp-smtp-production-main-85; dkim=pass header.i=@yandex.ru
From: Dmitry Antipov <dmantipov@yandex.ru>
To: Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	Kees Cook <kees@kernel.org>
Cc: linux-ide@vger.kernel.org,
	linux-hardening@vger.kernel.org,
	Dmitry Antipov <dmantipov@yandex.ru>
Subject: [PATCH] ata: annotate ports member of struct ata_host with __counted_by()
Date: Fri, 11 Dec 2026 17:47:11 +0300
Message-ID: <20261211144711.503834-1-dmantipov@yandex.ru>
X-Mailer: git-send-email 2.56.1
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

Annotate flexible array member of 'struct ata_host' with '__counted_by()'
attribute to improve array bounds checking when CONFIG_UBSAN_BOUNDS is
enabled, and adjust ata_host_alloc() to use convenient kzalloc_flex().

Signed-off-by: Dmitry Antipov <dmantipov@yandex.ru>
---
 drivers/ata/libata-core.c | 4 +---
 include/linux/libata.h    | 2 +-
 2 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/ata/libata-core.c b/drivers/ata/libata-core.c
index d234c83e0463..50b7ec4ada98 100644
--- a/drivers/ata/libata-core.c
+++ b/drivers/ata/libata-core.c
@@ -5898,13 +5898,11 @@ EXPORT_SYMBOL_GPL(ata_host_put);
 struct ata_host *ata_host_alloc(struct device *dev, int n_ports)
 {
 	struct ata_host *host;
-	size_t sz;
 	int i;
 	void *dr;
 
 	/* alloc a container for our list of ATA ports (buses) */
-	sz = sizeof(struct ata_host) + n_ports * sizeof(void *);
-	host = kzalloc(sz, GFP_KERNEL);
+	host = kzalloc_flex(*host, ports, n_ports);
 	if (!host)
 		return NULL;
 
diff --git a/include/linux/libata.h b/include/linux/libata.h
index 3bd74d79f812..246e4b65c283 100644
--- a/include/linux/libata.h
+++ b/include/linux/libata.h
@@ -641,7 +641,7 @@ struct ata_host {
 	struct task_struct	*eh_owner;
 
 	struct ata_port		*simplex_claimed;	/* channel owning the DMA */
-	struct ata_port		*ports[];
+	struct ata_port		*ports[] __counted_by(n_ports);
 };
 
 struct ata_queued_cmd {
-- 
2.56.1

