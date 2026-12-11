Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989229;
	b=wleQGME6IMK2u7EOWh3r5PxBYfqJIXKVq55H50tJ2LUbgzss89WsHjKkJwW2PlDSxeyY
	 HOHFRivI4LkXOT3hjCj9QTxFgPvL7siP7qapTaZKTHcnS5apysT5RpWl4LbL4e9V1RGSA
	 zff0v5oUr2Ylxf4BuOSRY4VGQ/zDNIAXCDZVEvGo331WjrFEx9zmNjp7jn8buE4qDg9FW
	 fTt0tp0XcScIaDFM8rGufw5cTdidc/qbcSWbGzgg8CmSws6delRUuRLJ7wekpDtLb3eKc
	 +zoNJVC9qOPrdrNhjDVV9w/qzVbmQHLiVg/Z4VZ4osQqOXKhfAxX1oZncIfkjBAn9Yw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989229;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=wc1IDhE09t+Ch7hNxJcHv3NSpP9TFO95MRy2G4BCi7A=;
	b=wJNF/hb29hfS6WWtXdVp/iJUayg+cTSjVmlVYW7OAs+t3vkzXIQlmXhWhpKBN5C0Oohh
	 5c3TbfXqUgI3OiNynFz1ypVhbt49ISXxpv3G5ON5nov4b8lkDIXcX+oGYDChjgRFTwi/D
	 1px+tS9oCBjFMhS1FJRmh92CZjqcNePcwF8AHqd//aT5YIOynkNSuqNcRg3pJIWRZycwK
	 UVsy84ED6MkapfWLDukCnLNXTvaF5+Nx3tyF0xX64mu04PjDnWc6UeUA5bcSBAX8TSf1q
	 HJScf53mweCONVu1f5y+PpMypD5EG+uScA2kQXdidTqZFPnvT42ksIlvHi+qtyUfHlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OFPVzclv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 133A7606A338;
	Fri, 11 Dec 2026 11:40:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OFPVzclv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3C63A1F0092B;
	Fri, 11 Dec 2026 11:40:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796989228;
	bh=wc1IDhE09t+Ch7hNxJcHv3NSpP9TFO95MRy2G4BCi7A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OFPVzclvrn+kgZDhvL/+Wzqp+FctrIVpObykisdiew1p+jcxZYiHUeh6Wm0Z046vp
	 p2peuNRuwA2afzfJiuDzXjXQ6Qa6aaUNQ7EUfJb2t1cmtIOD0n102rwvtNS1J18PGI
	 fSOrhAA+0LMBSp5D2fNc6m2lyrD5dzMXB7dj7Bs0Rl2AoEtaXzDyoobtnELjPFXIz4
	 c5OlkGZaWTcWc3fhEy1PEhlidDYGxtQDpVVysyJaJ1RRpVW5cKV9SS34afjK68pDZg
	 dCxvM8rZ0RkQzusU27uD4nwqKTTCiVUhsnacsZHL6JT8A9s2T59WOoToLhSpTclIhK
	 a7gfjMsX9Jghw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Viresh Kumar <vireshk@kernel.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	Jeff Garzik <jgarzik@pobox.com>,
	linux-ide@vger.kernel.org
Subject: [PATCH 1/9] ata: pata_arasan_cf: Use host->private_data in remove, suspend, and resume
Date: Fri, 11 Dec 2026 11:40:12 +0000
Message-ID: <20261211114020.3542807-2-lee@kernel.org>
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

arasan_cf_probe() stores acdev in host->private_data and never sets
host->ports[0]->private_data.  However, arasan_cf_remove(),
arasan_cf_suspend(), and arasan_cf_resume() read
host->ports[0]->private_data, causing a NULL pointer dereference.

Read acdev from host->private_data instead, matching the rest of the
driver.

Fixes: a480167b23ef ("pata_arasan_cf: Adding support for arasan compact flash host controller")
Closes: https://sashiko.dev/#/bug/linux-b785eb0a-be93-4158-9d85-c67963f1915b
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
Cc: Viresh Kumar <vireshk@kernel.org>
Cc: Damien Le Moal <dlemoal@kernel.org>
Cc: Niklas Cassel <cassel@kernel.org>
Cc: Jeff Garzik <jgarzik@pobox.com>
Cc: linux-ide@vger.kernel.org

 drivers/ata/pata_arasan_cf.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/ata/pata_arasan_cf.c b/drivers/ata/pata_arasan_cf.c
index 23717a6fd9a1..24437e151957 100644
--- a/drivers/ata/pata_arasan_cf.c
+++ b/drivers/ata/pata_arasan_cf.c
@@ -903,7 +903,7 @@ static int arasan_cf_probe(struct platform_device *pdev)
 static void arasan_cf_remove(struct platform_device *pdev)
 {
 	struct ata_host *host = platform_get_drvdata(pdev);
-	struct arasan_cf_dev *acdev = host->ports[0]->private_data;
+	struct arasan_cf_dev *acdev = host->private_data;
 
 	ata_host_detach(host);
 	cf_exit(acdev);
@@ -913,7 +913,7 @@ static void arasan_cf_remove(struct platform_device *pdev)
 static int arasan_cf_suspend(struct device *dev)
 {
 	struct ata_host *host = dev_get_drvdata(dev);
-	struct arasan_cf_dev *acdev = host->ports[0]->private_data;
+	struct arasan_cf_dev *acdev = host->private_data;
 
 	if (acdev->dma_chan)
 		dmaengine_terminate_all(acdev->dma_chan);
@@ -926,7 +926,7 @@ static int arasan_cf_suspend(struct device *dev)
 static int arasan_cf_resume(struct device *dev)
 {
 	struct ata_host *host = dev_get_drvdata(dev);
-	struct arasan_cf_dev *acdev = host->ports[0]->private_data;
+	struct arasan_cf_dev *acdev = host->private_data;
 
 	cf_init(acdev);
 	ata_host_resume(host);
-- 
2.56.1.987.g2ec0ab4260-goog

