Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=51.250.60.160
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796798379;
	b=3yk3qa/X89OI2GBxGM80bxwndY0QPbYMer56BOde/R2s8jFi15uhW0ZNWw7FwxsaPzMw
	 MV+iiEcpFPt/qeiP+V6xypnF4l7o4KKS15c82E5Rr5K+hyVvP+2BtpvRthMkOdbU9KO3t
	 GIM/2dZ/GCwR+2BYjj6jtND9nq/JZ/dzl2W7NrFzY0S7xzSDYDZqhI0ZmZa8ogitD3e7H
	 /Axmgnz6wkUxEb6/XixNvz1rX7upgdXxuuEnX6ikzliMfkC4rGzoGEOzFI+CQ4uP2HO6Z
	 BzEBjaTMMd+jbJBHD2GrGpPFY99R1RI/RKvC79YNW3H6hRbq1ZV415kZYeiJ+yX/F9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796798379;
	h=DMARC-Filter:Received:Received:X-Yandex-Fwd:DKIM-Signature:From:To:
	 Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=luTZj8+cPo1p5H6WLG0aUPMnTveTNxD8/nHiLsCI0j0=;
	b=DIOoqfAKRJq95Clzjj0/2EHk0TgM58VANmjJaafGNlNGLmn0TIN64dZTQI5PA64qvGjk
	 e8nWLVXTVx6PzCVGWIdH+EcRw1oDKvTLACJKWB/G8QAGXeNRTKQ37M35UsyAVHwmk/gXT
	 hT6IRYMinocUuI6xW+9a7st5MzH68HuETfQxfnxmfxv2Dv4lp4dHVESjnRWxdJOaebttO
	 xL6o66UiIziDkwVIOO3F47vYl8xiEVZtuza2KnWadJ1cmh7ZOEKaZNuqNmKwq/oSiVBV0
	 fG2tfUmVZm/b7X7j0sNKAxRlLy2bQlw8teFV6/mwHttmHFmCKleQFguPkQNUmkBE0oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=yandex.ru;
	spf=pass smtp.mailfrom=yandex.ru;
	dkim=pass header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b="i/suz7Lg";
	arc=none smtp.remote-ip=51.250.60.160
Received: from forward100d.mail.yandex.net (forward100d.mail.yandex.net [51.250.60.160])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE17B606A32D
	for <linux-ide@vger.kernel.org>; Wed,  9 Dec 2026 06:39:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE17B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=yandex.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=yandex.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=yandex.ru header.i=@yandex.ru header.a=rsa-sha256 header.s=mail header.b=i/suz7Lg
Received: from mail-nwsmtp-smtp-production-main-15 (mail-nwsmtp-smtp-production-main-15.yp-c.yandex.net)
	by forward100d.mail.yandex.net (postfix) with ESMTPS id 0E02AC3A3D;
	Wed, 09 Dec 2026 09:39:28 +0300 (MSK)
Received: by mail-nwsmtp-smtp-production-main-15 with ESMTPSA id QdLCNfRrRKo0-QYXkVPTX;
	Wed, 09 Dec 2026 09:39:27 +0300
X-Yandex-Fwd: 1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=yandex.ru; s=mail;
	t=1796798367; bh=luTZj8+cPo1p5H6WLG0aUPMnTveTNxD8/nHiLsCI0j0=;
	h=Message-ID:Date:Cc:Subject:To:From;
	b=i/suz7Lgj5WipOrYlUvLFQ+CgAIddGWILYjrYtlCcoxnbh6aVjdARo5sEcmbgw+W7
	 oE4xEgpuIUEMLfJDTxp9TvMQIGVWVBHmBrUvg9WosHwaId2WaLawBhfKuayDD/YwYb
	 JEtBhcj3dWygoul/dAEo2FmZueRK5ibGORX2exvY=
Authentication-Results: mail-nwsmtp-smtp-production-main-15; dkim=pass header.i=@yandex.ru
From: Dmitry Antipov <dmantipov@yandex.ru>
To: Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>
Cc: linux-ide@vger.kernel.org,
	Dmitry Antipov <dmantipov@yandex.ru>
Subject: [PATCH] ata: use memcpy_and_pad() where appropriate
Date: Wed,  9 Dec 2026 09:38:05 +0300
Message-ID: <20261209063805.521262-1-dmantipov@yandex.ru>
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

Prefer memcpy_and_pad() over memset()/memcpy() to simplify
acard_ahci_qc_prep(), ahci_qc_prep(), atapi_xlat(),
sata_fsl_qc_prep() and sil24_qc_prep().

Signed-off-by: Dmitry Antipov <dmantipov@yandex.ru>
---
 drivers/ata/acard-ahci.c  | 7 +++----
 drivers/ata/libahci.c     | 7 +++----
 drivers/ata/libata-scsi.c | 3 +--
 drivers/ata/sata_fsl.c    | 4 ++--
 drivers/ata/sata_sil24.c  | 4 ++--
 5 files changed, 11 insertions(+), 14 deletions(-)

diff --git a/drivers/ata/acard-ahci.c b/drivers/ata/acard-ahci.c
index 044b0bfdf46f..afd27b187123 100644
--- a/drivers/ata/acard-ahci.c
+++ b/drivers/ata/acard-ahci.c
@@ -226,10 +226,9 @@ static enum ata_completion_errors acard_ahci_qc_prep(struct ata_queued_cmd *qc)
 	cmd_tbl = pp->cmd_tbl + qc->hw_tag * AHCI_CMD_TBL_SZ;
 
 	ata_tf_to_fis(&qc->tf, qc->dev->link->pmp, 1, cmd_tbl);
-	if (is_atapi) {
-		memset(cmd_tbl + AHCI_CMD_TBL_CDB, 0, 32);
-		memcpy(cmd_tbl + AHCI_CMD_TBL_CDB, qc->cdb, qc->dev->cdb_len);
-	}
+	if (is_atapi)
+		memcpy_and_pad(cmd_tbl + AHCI_CMD_TBL_CDB, 32,
+			       qc->cdb, qc->dev->cdb_len, 0);
 
 	if (qc->flags & ATA_QCFLAG_DMAMAP)
 		acard_ahci_fill_sg(qc, cmd_tbl);
diff --git a/drivers/ata/libahci.c b/drivers/ata/libahci.c
index 5ce34683d468..2e28f736dc59 100644
--- a/drivers/ata/libahci.c
+++ b/drivers/ata/libahci.c
@@ -1712,10 +1712,9 @@ static enum ata_completion_errors ahci_qc_prep(struct ata_queued_cmd *qc)
 	cmd_tbl = pp->cmd_tbl + qc->hw_tag * AHCI_CMD_TBL_SZ;
 
 	ata_tf_to_fis(&qc->tf, qc->dev->link->pmp, 1, cmd_tbl);
-	if (is_atapi) {
-		memset(cmd_tbl + AHCI_CMD_TBL_CDB, 0, 32);
-		memcpy(cmd_tbl + AHCI_CMD_TBL_CDB, qc->cdb, qc->dev->cdb_len);
-	}
+	if (is_atapi)
+		memcpy_and_pad(cmd_tbl + AHCI_CMD_TBL_CDB, 32,
+			       qc->cdb, qc->dev->cdb_len, 0);
 
 	n_elem = 0;
 	if (qc->flags & ATA_QCFLAG_DMAMAP)
diff --git a/drivers/ata/libata-scsi.c b/drivers/ata/libata-scsi.c
index c08643571ce4..198c31aa2569 100644
--- a/drivers/ata/libata-scsi.c
+++ b/drivers/ata/libata-scsi.c
@@ -3188,8 +3188,7 @@ static unsigned int atapi_xlat(struct ata_queued_cmd *qc)
 	int using_pio = !nodata && (dev->flags & ATA_DFLAG_PIO);
 	unsigned int nbytes;
 
-	memset(qc->cdb, 0, dev->cdb_len);
-	memcpy(qc->cdb, scmd->cmnd, scmd->cmd_len);
+	memcpy_and_pad(qc->cdb, dev->cdb_len, scmd->cmnd, scmd->cmd_len, 0);
 
 	qc->complete_fn = atapi_qc_complete;
 
diff --git a/drivers/ata/sata_fsl.c b/drivers/ata/sata_fsl.c
index 987d8acf1486..845b30d86c91 100644
--- a/drivers/ata/sata_fsl.c
+++ b/drivers/ata/sata_fsl.c
@@ -516,8 +516,8 @@ static enum ata_completion_errors sata_fsl_qc_prep(struct ata_queued_cmd *qc)
 	/* setup "ACMD - atapi command" in cmd. desc. if this is ATAPI cmd */
 	if (ata_is_atapi(qc->tf.protocol)) {
 		desc_info |= ATAPI_CMD;
-		memset(&cd->cdb, 0, sizeof(cd->cdb));
-		memcpy(&cd->cdb, qc->cdb, qc->dev->cdb_len);
+		memcpy_and_pad(&cd->cdb, sizeof(cd->cdb),
+			       qc->cdb, qc->dev->cdb_len, 0);
 	}
 
 	if (qc->flags & ATA_QCFLAG_DMAMAP)
diff --git a/drivers/ata/sata_sil24.c b/drivers/ata/sata_sil24.c
index 7acd55b17b18..d45a913fef6e 100644
--- a/drivers/ata/sata_sil24.c
+++ b/drivers/ata/sata_sil24.c
@@ -860,8 +860,8 @@ static enum ata_completion_errors sil24_qc_prep(struct ata_queued_cmd *qc)
 	} else {
 		prb = &cb->atapi.prb;
 		sge = cb->atapi.sge;
-		memset(cb->atapi.cdb, 0, sizeof(cb->atapi.cdb));
-		memcpy(cb->atapi.cdb, qc->cdb, qc->dev->cdb_len);
+		memcpy_and_pad(cb->atapi.cdb, sizeof(cb->atapi.cdb),
+			       qc->cdb, qc->dev->cdb_len, 0);
 
 		if (ata_is_data(qc->tf.protocol)) {
 			if (qc->tf.flags & ATA_TFLAG_WRITE)
-- 
2.56.1

