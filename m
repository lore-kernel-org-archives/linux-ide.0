Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796020597;
	b=LO9391QvAOjjo1u5KVZTkcyZb25AEljPF9ccya2rECGgD5ALyRgtm7+d4YvRDbBP7Owi
	 98fVjQD1VxC3nyxpGcPhrOw6FY4w6cyF3MocchpDy7r+iopr0HJTdg37g/XoZUtiDjUIh
	 JU/6XU6eUyjBubXYpwsignKN3BtvfBFOtysa9mt0/1i6vjJgMtKfrZN2w+6CwUjLBeLvE
	 /TVzTeXW4ySn3KJvO2QRkhbQPiOYSnJXbRBAOPfVrBm6xj6B3hjT3S/sSonpKjnxnvYH4
	 gsnipLOLwIk7BzI+Xn9NRSHdTziUgipPwIlPhPJbZqCTt1N89pWnFutfLBCjMyRROlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020597;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qTrL4/9jM8t7yAmF2IG8ye/8M/WX8AYVFJWYbaSsj7w=;
	b=NdZF1bBWsydI8Ke9rGWLTPgwMoC8j5qHmIuiezVk/ptFGaMTD53uHkXdmgF042iR00BG
	 qhwP+35haY8zkzNvUkwn1WWEGK4w1qfzktrBlOKqupbAEBYEvElTYIZzBwq3hbQOHgItx
	 Hp+Nt8m9Wq0/fXHZ/XTL8ZGXnN8EpStp7K/+RaMFo5mf0AB1vkxFqtFabQgll8QHZ4nS3
	 85ZeaNLM5hIL1wAcGU6lsiQUXZm5TbT9L6tCKsKHV4BKaQkSXxmE0/km3ViQZhDh2+t+m
	 yLHdN3PjMixAcwgW2ig4xHhzrJsnlUd4bHDYp+dpEBr2y3KUFGQGLw85N2wrWkcTs5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SXpXLjPh;
	arc=none smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6282B606A68D
	for <linux-ide@vger.kernel.org>; Mon, 30 Nov 2026 06:36:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6282B606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SXpXLjPh
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cdb2893531bso5322185a12.1
        for <linux-ide@vger.kernel.org>; Sun, 29 Nov 2026 22:36:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796020596; x=1796625396; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qTrL4/9jM8t7yAmF2IG8ye/8M/WX8AYVFJWYbaSsj7w=;
        b=SXpXLjPhPwGNhYVF0ZbGcp9wro8+Fj4TCcEwo2FVHHpZbYaQNwYyh5MIjwqW8db0EP
         GHBoaNx/XjRVp2PkNySiZRJ56tpxHdWN6CAEMPW3zkxzFWA6UjJ5INiwSxAs7FVd3tEs
         SdRnibw0U6tArG1lvdkHVfKQSFwQZlOg1FoI6cb1z13A/m8pesrKXKiDalDQGyVOEk+s
         qMubh9NGmT8umgzzDKx5jd7yhzVIQfd5xL32GRbtCZZxMooYPGN8aHCZXKpRpAkiXfCA
         WD1gQfvdV9y8WfObjanbR5FBsl+mHaiD/s38p+wBsYUIU6Ps3LA0gVW9JlRwnc1G1mTz
         3ZYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796020596; x=1796625396;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=qTrL4/9jM8t7yAmF2IG8ye/8M/WX8AYVFJWYbaSsj7w=;
        b=LpupymhxU+ND4MAP7x9L2qCyuD3dJKrwUqBi0EoYSuCsxQoBWYDJ0vqxNGA8TkpfzX
         EZc3mQUfWXR442yMwnz07NKihYtDKemC2w6B8wSLjhqz0iCyzXZ8N0GCI7zlYnyf6JV5
         nJkdx+URpy4/QP7aDpeLgXl3RpM4ymP3p8ihFjuxbPod3iZjCSXZFxFB0rP4AVfaNL0X
         UxGbBCahJXiIvS0RHRWZwwbA8mwJntBt911XD34mos/yey+Re0MoMG0WyWo0cZTyCDWS
         KjsjhASRinHgsUP1cFcJjwYYNRKpBpBRa7D9EA1InWouBTDs1+6LNnDUkWrAVUMogRTO
         +zAA==
X-Forwarded-Encrypted: i=1; AL+hErG910PMSYST2Q0BRhdShLV5rRoebbIfv4eyvgj14ldNo/NFejAbhU5Hs7y/g0dL96JXHmTmLkMNvAc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8rPZMxQuDm6vyZAj59dqStRqI/+ICyLf5vyIK5JDJu/AYoVlfS
	26YweLvDZXDvXCEQGQbBL9aXLLzjE+kxjMH9E+Uet1b/C+kKTQRLZVcG
X-Gm-Gg: AZFdTZe3QPvV8wYk2X5JZIQTT3d2agq06L3hnNabKBTh0HU7Itrzi29QxbBmnsXiaeL
	CNwa1O2Z8KFb4sz6cqwjNT2hVTJYsznR4lTnvXL6o2cFHfmakEF7sblCQNy7APCXpXLCCuOhMZn
	MWZrGpVAH7Dpo5APiBiBwyYWq2RlRj1HqDCS5+cI7CR3PkLDgIPcMQQBwL5XnDJrTjeHuJGtSqg
	R4lzmd3SkK5hlcUiv+WaUf0ND3kz+Hqv2iA6eS9NlFbRcAsWw67FOAq4cWPHHTL1v3AS2wyctrC
	Am43HAkqHaxLY4sZUcs1a+HuhqaBkpgdispY4YG+m+Mi2bhlJIdaQhNZfEElUYn/FOrJ9Gaz7nJ
	BS69utCZp1XpWFByHU1JVukJjuAWvL8gQNe9f8Wh74yZ/wuCKa0xN8n0CrUOH6k6+V+9AkRG6G/
	ZofJ7PE9v8hxSd2xmR16583YA8ySeIxHURl03A+nW69PeOIbfikQSXMr8/MvMo4SBM1hcclZIMJ
	32XVnxw6xzn6l6WBQ3DibMGuUPMNQw5y/h3IW/7u/t7ZjBYKD2rtz2MaW72uXGEME8Pb/hgOREg
	UVcHtZzmkJwLRW33e9pBfGkfiAQ=
X-Received: by 2002:a05:6a21:7d05:b0:3e2:13d6:812c with SMTP id adf61e73a8af0-4014c94a647mr34096636637.32.1796020595631;
        Sun, 29 Nov 2026 22:36:35 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87285c14fsm17025929b3a.15.2026.11.29.22.36.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:36:35 -0800 (PST)
From: Inochi Amaoto <inochiama@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Aksh Garg <a-garg7@ti.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Vladimir Oltean <olteanv@gmail.com>,
	Rhys Tumelty <rhys@tumelty.co.uk>,
	Inochi Amaoto <inochiama@gmail.com>,
	Qiang Yu <qiang.yu@oss.qualcomm.com>,
	Manikandan K Pillai <mpillai@cadence.com>,
	"vladimir.oltean@nxp.com" <vladimir.oltean@nxp.com>,
	Hans Zhang <18255117159@163.com>,
	Yao Zi <me@ziyao.cc>
Cc: linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-ide@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-pci@vger.kernel.org,
	linux-phy@lists.infradead.org,
	Yixun Lan <dlan@gentoo.org>,
	Longbin Li <looong.bin@gmail.com>
Subject: [PATCH v6 2/8] phy: core: Add common helper for get phy phandle by index
Date: Mon, 30 Nov 2026 14:36:01 +0800
Message-ID: <20261130063607.294823-3-inochiama@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130063607.294823-1-inochiama@gmail.com>
References: <20261130063607.294823-1-inochiama@gmail.com>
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

Two phy helpers use index to get phy phandle of a device node,
add a common function for the future reuse.

Signed-off-by: Inochi Amaoto <inochiama@gmail.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
---
 drivers/phy/phy-core.c | 57 ++++++++++++++++++++++++------------------
 1 file changed, 33 insertions(+), 24 deletions(-)

diff --git a/drivers/phy/phy-core.c b/drivers/phy/phy-core.c
index b7550ca37e66..efbd7e139dce 100644
--- a/drivers/phy/phy-core.c
+++ b/drivers/phy/phy-core.c
@@ -697,38 +697,55 @@ static struct phy *_of_phy_get(struct device_node *np, int index)
 	return phy;
 }
 
+/**
+ * _of_phy_get_by_index() - lookup and obtain a reference to a phy using a
+ * device_node by index.
+ * @np: device_node for which to get the phy
+ * @index: index of the phy from device's point of view
+ *
+ * Returns: the phy device, after getting a refcount to it; or
+ * -ENODEV if there is no such phy. The caller is responsible for
+ * calling of_phy_put() to release that count.
+ */
+static struct phy *_of_phy_get_by_index(struct device_node *np, int index)
+{
+	struct phy *phy;
+
+	phy = _of_phy_get(np, index);
+	if (IS_ERR(phy))
+		return phy;
+
+	if (!try_module_get(phy->ops->owner)) {
+		phy = ERR_PTR(-EPROBE_DEFER);
+		return phy;
+	}
+
+	get_device(&phy->dev);
+
+	return phy;
+}
+
 /**
  * of_phy_get() - lookup and obtain a reference to a phy using a device_node.
  * @np: device_node for which to get the phy
  * @con_id: name of the phy from device's point of view
  *
- * Returns: the phy driver, after getting a refcount to it; or
+ * Returns: the phy device, after getting a refcount to it; or
  * -ENODEV if there is no such phy. The caller is responsible for
  * calling of_phy_put() to release that count.
  */
 struct phy *of_phy_get(struct device_node *np, const char *con_id)
 {
-	struct phy *phy = NULL;
+	struct phy *phy;
 	int index = 0;
 
 	if (con_id)
 		index = of_property_match_string(np, "phy-names", con_id);
 
 	mutex_lock(&phy_provider_mutex);
-
-	phy = _of_phy_get(np, index);
-	if (IS_ERR(phy))
-		goto out_unlock;
-
-	if (!try_module_get(phy->ops->owner)) {
-		phy = ERR_PTR(-EPROBE_DEFER);
-		goto out_unlock;
-	}
-
-	get_device(&phy->dev);
-
-out_unlock:
+	phy = _of_phy_get_by_index(np, index);
 	mutex_unlock(&phy_provider_mutex);
+
 	return phy;
 }
 EXPORT_SYMBOL_GPL(of_phy_get);
@@ -1001,20 +1018,12 @@ struct phy *devm_of_phy_get_by_index(struct device *dev, struct device_node *np,
 		return ERR_PTR(-ENOMEM);
 
 	mutex_lock(&phy_provider_mutex);
-	phy = _of_phy_get(np, index);
+	phy = _of_phy_get_by_index(np, index);
 	if (IS_ERR(phy)) {
 		devres_free(ptr);
 		goto out_unlock;
 	}
 
-	if (!try_module_get(phy->ops->owner)) {
-		devres_free(ptr);
-		phy = ERR_PTR(-EPROBE_DEFER);
-		goto out_unlock;
-	}
-
-	get_device(&phy->dev);
-
 	*ptr = phy;
 	devres_add(dev, ptr);
 
-- 
2.56.1

