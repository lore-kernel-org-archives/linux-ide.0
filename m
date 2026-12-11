Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989235;
	b=P0Zk/t3XFsQ8aHuduuFaeRtML11I5knqukfVJe+YJMTlRDPo1rXSGuWjLBg2JJeD5UE7
	 n95KcKDqCF4f8DTAhv0svUL1u+ySjAHTBg7yqSA5weToUHJoCDF9+9QOTNSpfpqwUmTWs
	 JP/s4fCjitVfeVu3RXQhC612OwlZCrmLnQQCJO3NvvOSCVaRtVYP3kowf/Lg1RIYFDa5i
	 4EgAnhgTnaNkmor/7OHPos1szeLna0Bd09SEYc3eY5+WSurgJcgQ8dryRSWTNhQUW0KR7
	 vXZMclJUrcffsLYfMmCZu7e4nhQ6pExx98N9nGiIkQ0YYfDVCqjmx04/EofDb8SOlzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989235;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=6YJ6PbTEDDQ+DpLVBMqQJopaoF44Fojd8gjq7JSky64=;
	b=GfkO3/ayavKVfWedO+vors3EFFJsl/LYHbxvETRg8sJEAVPeZlqpxHZLwfYnTTHCooRK
	 atPosOCJ+EtMXshWCnpDEfACoUlPLJNk03Ni7Ily9soiewfGDHabmj5CQmhN8Kokxo3vh
	 /lOyIluL5bYrs7rh0V0iFE7oLw9sjCpCPfAlfvu1iFE7VRgV1RzZzl5fSDvrapc6210mk
	 re5qTA78eivR/b/8nboPy2z6EOMjCizW9uSlJA3dx4G02irbgh2sge9v3cXmvur6tIZRf
	 uNL/c1LRCS8oxFuxWcv70dN08h20uI+ur/eAAB7s951BXrjhhA4JuH9W1M8HWSbWh8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UHTFti2A;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B2EE606A334;
	Fri, 11 Dec 2026 11:40:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UHTFti2A
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D014E1F00A17;
	Fri, 11 Dec 2026 11:40:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796989234;
	bh=6YJ6PbTEDDQ+DpLVBMqQJopaoF44Fojd8gjq7JSky64=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UHTFti2An02pOti2lBukPqArTQAWdR7gDgAURxhWf0MOFWmMHBNmHZYsVbnHwKR2J
	 Rz/0FO3OqNTYbjQdsVVtq8EIIkfvfHN3HzLQ/OZ+nK3pUZZAm+M9Trz8Y2I9lu0NcA
	 FjxB40IOUaXdNp5gqtppTPJ7xW0Xz6apKst0KeHVqp/JgIY2szLoeJC6eZUwvaEkrc
	 xL+v1SCGsTzKRzw7amqiz8w6+xU8pGDzRQmkcAyjXsVsUi9Mieg1+3OUHz3utaBYgU
	 B16FJNYadokhHMGuTa/O+Zn719M1AUqhWe/Mxylgd5FTYYI2PKg7jxSFYbGw+byapo
	 hlvpWeYOsF1mg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	Mark Miesfeld <mmiesfeld@amcc.com>,
	Stefan Roese <sr@denx.de>,
	Tejun Heo <tj@kernel.org>,
	Mans Rullgard <mans@mansr.com>,
	linux-ide@vger.kernel.org
Subject: [PATCH 4/9] ata: sata_dwc_460ex: Do not call phy_exit() when phy_init() fails
Date: Fri, 11 Dec 2026 11:40:15 +0000
Message-ID: <20261211114020.3542807-5-lee@kernel.org>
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

If phy_init() fails during sata_dwc_probe(), jumping to error_out
unconditionally calls phy_exit(), underflowing phy->init_count.

Jump directly to error_dma_exit on phy_init() failure so phy_exit() is
only called when phy_init() succeeded.

Fixes: 0f48debdb906 ("ata: sata_dwc_460ex: add phy support")
Closes: https://sashiko.dev/#/bug/linux-f1ab9d9a-d931-4f17-9273-77c53b4970f8
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
Cc: Damien Le Moal <dlemoal@kernel.org>
Cc: Niklas Cassel <cassel@kernel.org>
Cc: Mark Miesfeld <mmiesfeld@amcc.com>
Cc: Stefan Roese <sr@denx.de>
Cc: Tejun Heo <tj@kernel.org>
Cc: Mans Rullgard <mans@mansr.com>
Cc: linux-ide@vger.kernel.org

 drivers/ata/sata_dwc_460ex.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/ata/sata_dwc_460ex.c b/drivers/ata/sata_dwc_460ex.c
index 9658b296fe1f..f5911f98cc46 100644
--- a/drivers/ata/sata_dwc_460ex.c
+++ b/drivers/ata/sata_dwc_460ex.c
@@ -1180,7 +1180,7 @@ static int sata_dwc_probe(struct platform_device *ofdev)
 
 	err = phy_init(hsdev->phy);
 	if (err)
-		goto error_out;
+		goto error_dma_exit;
 
 	/*
 	 * Now, register with libATA core, this will also initiate the
-- 
2.56.1.987.g2ec0ab4260-goog

