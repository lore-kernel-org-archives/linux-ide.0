Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989232;
	b=Sddim/RPmlR98mHabPHnAo7cGgPhj7Opax+lKAQamYdC8HYD1q1g1hkdLlD6DBJSKhtE
	 n44RV5aSp3V6bVlmPpCrF4NM+/5vp0XPAuRamSUhTVXKjdYGIJ9G9J+CIzlzzyZPaCZKV
	 nreUTxI2wQdwVPL/UT8sz9/zrazi1NCtXZt1xjKF/+R+wr8S4b6LFeKJj+vc3DkgkBG9d
	 hBV4lb80asDuABcgwvxhu7RPeC24olEnyddjPgm2R/qXJCeu2ySsr48+/7/1d5KfNTgSZ
	 bcPBla4YWUwjv4Mt7F9URclxGiatTDJuHm5TLTUwcRfk5WkLkAbD9ebjEHB9dYlklfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989232;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=kKe9ihRFHjzHcDHpI9dwWDYcanfTIl6zCWucv8mHrIs=;
	b=BM26u3OSwY+cWD6ZIH6pswNFm9BV80Vsz5A8ITEuXgN0UDkFkQrlDj6RV/LUhcyhjAZf
	 ahoKW7h3/IojFzYF8uNMbwNwnBWowMDptnAMDJcbatAn0/FNNQIfYVtQ0mvPIQWKpglnw
	 xvE2ibuuFvr3/Gl2EPZwHPjASwSgsRvGT8gLfZKP+wrTwmoDc1AaHPi6GzThymyCtOsAm
	 XYrJtCIsEZXxrHuJpI5H8ZoL5NzpVuTwLIyQeP3d00T6TYcDM6XCTESzgLUV4F4UwXXVa
	 LFGfrqPLr9hDNPXjwWveTfMZl0QvAgixXfjJhOASftYR40jKppaP6JqjetopX7rR2oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FNlwxJ5K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0A15606A327;
	Fri, 11 Dec 2026 11:40:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FNlwxJ5K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C39BC1F00A12;
	Fri, 11 Dec 2026 11:40:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796989232;
	bh=kKe9ihRFHjzHcDHpI9dwWDYcanfTIl6zCWucv8mHrIs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FNlwxJ5KthVkMpA2sZzuXXC4DMBDqO8WosRUg/Dc//y1OdZUjwl61ofEzU5l/i8oz
	 x8R5Iekr6yxUCVkzamwe5ypwOdkPACWF1sFx7PShL+x6sGiUiEt2MxVj+wK8au7sX1
	 MMaFhdCX2QT1ev1sXMXCdmSWq7V2nVrAydxnMmx2R9yCFEDmbGX0cx0lgIN8SQfj2F
	 Ktz6F15U8xOLLgzjJMxV6SVHSvhYqUZNsdsCvHOz46uv9lfu7sfRhiULA0fvYa5QEC
	 UTokZv2TfzftVJYA9hG9orf6omzqS1H+xxdMnqEPbA2rPOgQibcMQAtJ8dNYS8GItZ
	 VXW0GBCpmhLvw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	Mark Miesfeld <mmiesfeld@amcc.com>,
	Stefan Roese <sr@denx.de>,
	Mans Rullgard <mans@mansr.com>,
	Tejun Heo <tj@kernel.org>,
	linux-ide@vger.kernel.org
Subject: [PATCH 3/9] ata: sata_dwc_460ex: Release old DMA resources on probe failure
Date: Fri, 11 Dec 2026 11:40:14 +0000
Message-ID: <20261211114020.3542807-4-lee@kernel.org>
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

When CONFIG_SATA_DWC_OLD_DMA is enabled and sata_dwc_dma_init_old()
succeeds, probe failures in devm_phy_optional_get(), phy_init(), or
ata_host_activate() never call sata_dwc_dma_exit_old().  Devres then
frees hsdev and hsdev->dma while the non-devres DMA device and its
shared IRQ remain registered, leading to a use-after-free.

Add an error_dma_exit unwind path that calls sata_dwc_dma_exit_old()
on all post-DMA probe failures.

Fixes: 50b433753df6 ("ata: sata_dwc_460ex: use "dmas" DT property to find dma channel")
Fixes: 0f48debdb906 ("ata: sata_dwc_460ex: add phy support")
Closes: https://sashiko.dev/#/bug/linux-4f29918f-8b5f-48b5-ab4d-aa40ae6890e7
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
Cc: Damien Le Moal <dlemoal@kernel.org>
Cc: Niklas Cassel <cassel@kernel.org>
Cc: Mark Miesfeld <mmiesfeld@amcc.com>
Cc: Stefan Roese <sr@denx.de>
Cc: Mans Rullgard <mans@mansr.com>
Cc: Tejun Heo <tj@kernel.org>
Cc: linux-ide@vger.kernel.org

 drivers/ata/sata_dwc_460ex.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/ata/sata_dwc_460ex.c b/drivers/ata/sata_dwc_460ex.c
index c05dd172f75d..9658b296fe1f 100644
--- a/drivers/ata/sata_dwc_460ex.c
+++ b/drivers/ata/sata_dwc_460ex.c
@@ -1173,8 +1173,10 @@ static int sata_dwc_probe(struct platform_device *ofdev)
 #endif
 
 	hsdev->phy = devm_phy_optional_get(dev, "sata-phy");
-	if (IS_ERR(hsdev->phy))
-		return PTR_ERR(hsdev->phy);
+	if (IS_ERR(hsdev->phy)) {
+		err = PTR_ERR(hsdev->phy);
+		goto error_dma_exit;
+	}
 
 	err = phy_init(hsdev->phy);
 	if (err)
@@ -1198,6 +1200,10 @@ static int sata_dwc_probe(struct platform_device *ofdev)
 
 error_out:
 	phy_exit(hsdev->phy);
+error_dma_exit:
+#ifdef CONFIG_SATA_DWC_OLD_DMA
+	sata_dwc_dma_exit_old(hsdev);
+#endif
 	return err;
 }
 
-- 
2.56.1.987.g2ec0ab4260-goog

