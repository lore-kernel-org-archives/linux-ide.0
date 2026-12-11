Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989231;
	b=U8yga10inoMkxAuu00n3sTKML/t5EFNi/1IbNM1FK+SkRFAWaHQw/SqTS34+Ldsovqim
	 JlRbMwyCetkLHrHTrAqmh6k1Ci0lijJ1gchPY6xErvVTNYeqm8ndDmou0vlYkjLSCs46Y
	 jb9zLEebocMMArUiQjfU+/qDtRAS87rk7M+JnqG6625+ayJrhiigdmk/LTBTJG6oUOS7M
	 Srryrrhe+kqCAT2v/mFesX5z79T1ZcyF6SGSt1nk0jgOd1WR13WsqiYHeSGheeXuLq++v
	 MyrgB8GPxIkDqnvteSjzL2qiDLq6LLNB/g8wmaIs/cMjv77UHpyevTOCs8g8i5u7Q1w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989231;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=gou2BAQIr9VSnfBXZn4Yx6W53Z0DNEdu5jS+BwhYpzo=;
	b=rz1ZbWxwnP/U5+MQCHHfZ/fv5plYPb1r9b9kKJkfknCbqqdXXLHOENCF9Q69L4ecujis
	 fqUwbXQduvoq9ylK7slXqqP1aTvs2XOGD0ETUZABG+N1KVJ40cIUqmHMZA6PwR8bV8P9A
	 zG2gVrym98hH2rmrE/cMDuqfKo4psK8hLLVBAI7lQSh1LwtXdUZG9vWr4vZlvGR71p5xb
	 MqQ8yCUbokQ3IcvUiHSkjlkCTBPnJ2znmCbgNVHoSXY2vYNrQ+j13FGzYGvItkMX15zPG
	 8QAE6Fh04KacId/NoQJp+iy0nQ+Ct09yWz1K1AabEvlwF/wTu4tI5VjHMwr5s1virkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="IC/3MWVK";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4D74606A31D;
	Fri, 11 Dec 2026 11:40:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IC/3MWVK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03DDF1F00A11;
	Fri, 11 Dec 2026 11:40:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796989230;
	bh=gou2BAQIr9VSnfBXZn4Yx6W53Z0DNEdu5jS+BwhYpzo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=IC/3MWVKSclmEbCAPYGfy+sqocFTm2tv66JprNV43LlL7dye+2X65b4xhg24cwsQl
	 fKzh5k+FIGODjy/j9l+4FVhdZ8ro1fDfIbiDBTkfV4W9y9/hvP08pT+QIxFjgOOvRn
	 5oTVxmAgMVdzqExH1fQDMifIPxHaPVtlHz2VCdSjjWnsreVqENjJy3c17aA2NaOogS
	 hE5owul0bSKbFG3Ri4voSqe2OlcHfuTYIXjai+0wgorx9x3tq/PH3UEXIZ9bzrZZKx
	 dUKcuD8KZ9Q0ko9X+a8HO+6NSvwlv1b3wSSPtAaW+S7C6zJ4UDxPKhRlmcrJScdQ3e
	 gqkoKq0VOOcdA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Viresh Kumar <vireshk@kernel.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	Jeff Garzik <jgarzik@pobox.com>,
	linux-ide@vger.kernel.org
Subject: [PATCH 2/9] ata: pata_arasan_cf: Reinitialise completions and terminate DMA synchronously
Date: Fri, 11 Dec 2026 11:40:13 +0000
Message-ID: <20261211114020.3542807-3-lee@kernel.org>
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

acdev->dma_completion and acdev->cf_completion are initialised once in
arasan_cf_probe() and never reinitialised before starting a transfer.
A late completion after a timeout leaves a stale completion count that
prematurely wakes the next transfer, and dmaengine_terminate_all() does
not wait for an in-flight DMA callback to finish.

Reinitialise acdev->dma_completion before submitting the DMA transfer,
reinitialise acdev->cf_completion under the host lock before asserting
XFER_START, and use dmaengine_terminate_sync() on DMA timeout.

Fixes: a480167b23ef ("pata_arasan_cf: Adding support for arasan compact flash host controller")
Closes: https://sashiko.dev/#/bug/linux-2b2d0bdd-2350-4894-ab87-c1e6897eca2d
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
Cc: Viresh Kumar <vireshk@kernel.org>
Cc: Damien Le Moal <dlemoal@kernel.org>
Cc: Niklas Cassel <cassel@kernel.org>
Cc: Jeff Garzik <jgarzik@pobox.com>
Cc: linux-ide@vger.kernel.org

 drivers/ata/pata_arasan_cf.c | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/drivers/ata/pata_arasan_cf.c b/drivers/ata/pata_arasan_cf.c
index 24437e151957..46c2e691449e 100644
--- a/drivers/ata/pata_arasan_cf.c
+++ b/drivers/ata/pata_arasan_cf.c
@@ -401,6 +401,7 @@ dma_xfer(struct arasan_cf_dev *acdev, dma_addr_t src, dma_addr_t dest, u32 len)
 		return -EAGAIN;
 	}
 
+	reinit_completion(&acdev->dma_completion);
 	dmaengine_desc_set_callback(tx, dma_callback, NULL, acdev);
 	cookie = dmaengine_submit(tx);
 
@@ -414,7 +415,7 @@ dma_xfer(struct arasan_cf_dev *acdev, dma_addr_t src, dma_addr_t dest, u32 len)
 
 	/* Wait for DMA to complete */
 	if (!wait_for_completion_timeout(&acdev->dma_completion, TIMEOUT)) {
-		dmaengine_terminate_all(chan);
+		dmaengine_terminate_sync(chan);
 		dev_err(acdev->host->dev, "wait_for_completion_timeout\n");
 		return -ETIMEDOUT;
 	}
@@ -449,6 +450,7 @@ static int sg_xfer(struct arasan_cf_dev *acdev, struct scatterlist *sg)
 	while (sglen) {
 		xfer_cnt = min(sglen, MAX_XFER_COUNT);
 		spin_lock_irqsave(&acdev->host->lock, flags);
+		reinit_completion(&acdev->cf_completion);
 		xfer_ctr = readl(acdev->vbase + XFER_CTR) &
 			~XFER_COUNT_MASK;
 		writel(xfer_ctr | xfer_cnt | XFER_START,
@@ -613,20 +615,15 @@ static irqreturn_t arasan_cf_interrupt(int irq, void *dev)
 		acdev->dma_status = ATA_DMA_ERR;
 		writel(readl(acdev->vbase + XFER_CTR) & ~XFER_START,
 				acdev->vbase + XFER_CTR);
-		spin_unlock_irqrestore(&acdev->host->lock, flags);
 		complete(&acdev->cf_completion);
+		spin_unlock_irqrestore(&acdev->host->lock, flags);
 		dev_err(acdev->host->dev, "pio xfer err irq\n");
 		return IRQ_HANDLED;
 	}
 
-	spin_unlock_irqrestore(&acdev->host->lock, flags);
-
 	if (irqsts & BUF_AVAIL_IRQ) {
 		complete(&acdev->cf_completion);
-		return IRQ_HANDLED;
-	}
-
-	if (irqsts & XFER_DONE_IRQ) {
+	} else if (irqsts & XFER_DONE_IRQ) {
 		struct ata_queued_cmd *qc = acdev->qc;
 
 		/* Send Complete only for write */
@@ -634,6 +631,8 @@ static irqreturn_t arasan_cf_interrupt(int irq, void *dev)
 			complete(&acdev->cf_completion);
 	}
 
+	spin_unlock_irqrestore(&acdev->host->lock, flags);
+
 	return IRQ_HANDLED;
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog

