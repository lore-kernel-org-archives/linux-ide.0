Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=93.77.172.64
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910977;
	b=bhG+RhDmbqQcZfqdWvNULEARYTQTOedKGG3s/sFu02llb6RVgt5x966SkNIhoGZ6MQ6a
	 Mkx/1/M7PEnjjvT59rdL1JknPDW6BUx3ebZx1owPnBAQh+CKWQMKQZXft+/jKNKnsAIzj
	 oAbfA8isigb4Vhz+bxZ4kzrg4JUP3jFlAsf/lHMn4DZsvF/rr0j4NJNBEsZy5KJHjZAOh
	 u60WJdE4Eal42Y1pbRS6grchUj55xpyJngbIHdQhqodEQtVqgrFhC+C1W016/G+xhuntl
	 6kjxus8Zt1f8Nun+qs76sLjioOqv+67OTNIuY1Wwq7zge3w9sPBF8g0sVvdwr/rCTgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910977;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jcgelK4KN8EXTHhmDPqiEkT1zHCEHCM0xcJeeI7W2Ks=;
	b=GGw3j+L53Bd+uv2rt3fv+qQjwL67t65xhycTa7mbR1PjdiNuQmuAM+sTnqgN7udIiIXo
	 F1kqZI+voi/ZxAHJVVvrvPnMa08AgWl+uiS0JlyH5tP2I5+ryV3MjDmlinmoLv1Fjp/AN
	 17EQ+t7RiiGpXUQFLHjGwJvpM4FTYv2qgr+qKBss1FxQnOnVEKX3oXrqVh8NlUe49BLJg
	 QbQ8j5Ohv0oBc5vzjojaBF3CEttLu5VA8wvOID9S2KYZKUoX9WSJmFATZbQppiuk5+MAz
	 ee9nG3+Cr/GXA7/fjyIyqqQk5s1re9GtrWcmMbdmt0yW2SXVmVzpWuowVxzHB7r5vFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex.ru;
	spf=pass smtp.mailfrom=yandex.ru;
	dkim=pass header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=wmTaLOum;
	arc=none smtp.remote-ip=93.77.172.64
Received: from forward100e.mail.yandex.net (forward100e.mail.yandex.net [93.77.172.64])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADEC3606A32D
	for <linux-ide@vger.kernel.org>; Thu, 10 Dec 2026 13:56:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADEC3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=wmTaLOum
Received: from mail-nwsmtp-smtp-production-main-40 (mail-nwsmtp-smtp-production-main-40.yp-c.yandex.net)
	by forward100e.mail.yandex.net (postfix) with ESMTPS id BC9A5C0070;
	Thu, 10 Dec 2026 16:56:05 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-40 with ESMTPSA id 2uTQhUAg0iE0-7QotpUWf;
	Thu, 10 Dec 2026 16:56:05 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
	t=1796910965; bh=jcgelK4KN8EXTHhmDPqiEkT1zHCEHCM0xcJeeI7W2Ks=;
	h=Message-ID:Date:Cc:Subject:To:From;
	b=wmTaLOumokAwzmkz1hfRrj6xD/yFUpY5Bl6bfCsYGNLbgd9tV17XJ69k2YvNcrti9
	 HbxecFiBDACfk+gscu8OTr/uA81sTJnxQ3vmPoYtDWgiEWr84kUW0051MqbYMIrokn
	 Fagis0xQDHStisCTtdAZiJjJf1TK2/+9CpNscXtg=
Authentication-Results: mail-nwsmtp-smtp-production-main-40; dkim=pass header.i=@yandex.ru
From: Dmitry Antipov <dmantipov@yandex.ru>
To: Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>
Cc: linux-ide@vger.kernel.org,
	Dmitry Antipov <dmantipov@yandex.ru>
Subject: [PATCH v2] ata: cleanup struct ata_queued_cmd
Date: Thu, 10 Dec 2026 16:55:43 +0300
Message-ID: <20261210135543.3610001-1-dmantipov@yandex.ru>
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

Since the last user of 'sgent' field goes away in commit ff8072d589dc
("ata: libata: remove references to non-existing error_handler()"),
remove this leftover from 'struct ata_queued_cmd'. Alongside with
converting 'flags' to 'unsigned int' (which is pretty enough to hold
all existing ATA_QCFLAG values), this shrinks 'struct ata_queued_cmd'
by 40 bytes (including implicit 4-byte padding as noticed by pahole).
Adjust format specifier in pata_macio_qc_prep() to match type as well.

Signed-off-by: Dmitry Antipov <dmantipov@yandex.ru>
---
v2: adjust format specifier in pata_macio_qc_prep() (Sashiko),
    test with 'make allmodconfig' for PPC as well
---
 drivers/ata/pata_macio.c | 2 +-
 include/linux/libata.h   | 4 +---
 2 files changed, 2 insertions(+), 4 deletions(-)

diff --git a/drivers/ata/pata_macio.c b/drivers/ata/pata_macio.c
index a11a1eae2ae8..6ba33a112456 100644
--- a/drivers/ata/pata_macio.c
+++ b/drivers/ata/pata_macio.c
@@ -533,7 +533,7 @@ static enum ata_completion_errors pata_macio_qc_prep(struct ata_queued_cmd *qc)
 	struct dbdma_cmd *table;
 	unsigned int si, pi;
 
-	dev_dbgdma(priv->dev, "%s: qc %p flags %lx, write %d dev %d\n",
+	dev_dbgdma(priv->dev, "%s: qc %p flags %x, write %d dev %d\n",
 		   __func__, qc, qc->flags, write, qc->dev->devno);
 
 	if (!(qc->flags & ATA_QCFLAG_DMAMAP))
diff --git a/include/linux/libata.h b/include/linux/libata.h
index 3bd74d79f812..ecca919859d2 100644
--- a/include/linux/libata.h
+++ b/include/linux/libata.h
@@ -654,7 +654,7 @@ struct ata_queued_cmd {
 	struct ata_taskfile	tf;
 	u8			cdb[ATAPI_CDB_LEN];
 
-	unsigned long		flags;		/* ATA_QCFLAG_xxx */
+	unsigned int		flags;		/* ATA_QCFLAG_xxx */
 	unsigned int		tag;		/* libata core tag */
 	unsigned int		hw_tag;		/* driver tag */
 	unsigned int		n_elem;
@@ -668,8 +668,6 @@ struct ata_queued_cmd {
 	unsigned int		extrabytes;
 	unsigned int		curbytes;
 
-	struct scatterlist	sgent;
-
 	struct scatterlist	*sg;
 
 	struct scatterlist	*cursg;
-- 
2.56.1

