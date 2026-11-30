Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796020615;
	b=qUmagoJX4/2I2SxC46JpmAzUc7b86v7B90arDvMIdCiHa0IccwO8K3uXoFBwKtJaBDz1
	 XuMk9ty0ilE0eC2dImbS15//zw4vCBN3cA3Z5jGhxeRxJPCAtpPNX7O7DE8ailjoz91Xu
	 CpXdeDP7qrEbDKerlsXu+7P4kmurvEOl+R6gdso7GBvI/7ryewqQ85NPX7dSfyweUey+A
	 8nQ+JUFFnkrFHPkNEnC09YyyW5yw6fLqTleHrfFR2hJpVsgWX3fsJA+DHZ8JsDH/N05Wm
	 OwLmiTCgm6KuHVZZDcgzckEFwxeynoeiHFKixcVmAsKlsQoTJc6dNt8NBGD3sB7hhxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020615;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Vomciqv5bxEANES7IwwNCT4Yn1g7YW0OfHq388RF0Lw=;
	b=k1HgZwaQp4ZFEYPVM90Ux1izUGeAsbK3GXOcLRKLiYfZC7rodifssT3h7RkNeOHSzs4Q
	 KISQucrBrHpc8ax/gQPHNxmoQ4p0brZr4bXj04+pFBi10Cw6N03FqIVi6ShoXkw54d9zX
	 5A80GvQYEnSs26elJPMaIZWMycLScE94qcf2WC87nAgAh5bMQshznjHBo2bzYhuu7GxVR
	 x/iRc2GbbiNzHWOSW7/Chi1UBQGyR4Mv5OoyqiYmTUFMrBMOxT1eBQa+zST7kMLfLE+Ix
	 OkWdqRMTWVIVPx6m5dz+AM7xr1fFnkh7zzMxC8x+yLLBWH6TdqwSYfnyl3Z0ofLlBVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XWnIx1GW;
	arc=none smtp.remote-ip=209.85.216.41
Received: from mail-pj1-f41.google.com (mail-pj1-f41.google.com [209.85.216.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7E85606A320
	for <linux-ide@vger.kernel.org>; Mon, 30 Nov 2026 06:36:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7E85606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XWnIx1GW
Received: by mail-pj1-f41.google.com with SMTP id 98e67ed59e1d1-3ac9f49b984so5560988a91.1
        for <linux-ide@vger.kernel.org>; Sun, 29 Nov 2026 22:36:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796020614; x=1796625414; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vomciqv5bxEANES7IwwNCT4Yn1g7YW0OfHq388RF0Lw=;
        b=XWnIx1GWzuhXPShV2ZbUWizdvd2jTDJSjoAgWqxqDncaryIiJ/qhXa6LM5wS8m1O/L
         RJ949OZnzCEDv5c5DE75LjC2Pd6rCKt8kO46enNgY24HEiC+uq2USenTynn2EGlakGVA
         6cDWi9nRo3e66rc5zXTP7UDNxj8ubnRidPfM5xdLAfIr7DXRB9nMD/UjRLgpCz5OnxJY
         bA7AVLXwJ359ohsX6n0FJOJLkTb9VeKaS3XVYQRvvtheFzVr70xy845CVIhVHbKKbJU8
         ucENTq8vGRT3gCZMYV9eEF6UIMJso7u84b0ptPZ9nozlH0KcQwuJdLku4k4gxAHh22H6
         YMuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796020614; x=1796625414;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vomciqv5bxEANES7IwwNCT4Yn1g7YW0OfHq388RF0Lw=;
        b=zc6YAAZVNBLEL9/yp86J+cRCCCPzqoJ+0CqVaO4/2JvKvlwt4AIyxcTHKOT844DfWO
         eN0bcgWhOVfcF3DQ2nshVLg/l6tKskqpAkrW8eyxeB0TqTEV5Zx/2dY2XLCwbYI4Oiob
         SiAaiHLe83ZQaX1dfFTSHa8QpxAWoQPrQWmOrSpVwbvWmFLNDqwjNj4tswZXP1gWUcxH
         CI8T10//F6VrRAx7aGXBk9b2xyPybEUtqP2rNvEAyf7JYTl3TyBtMN21cjrxrlb9I+is
         01Cddx9c6qxe1csfAlSOw+UynrUh+CTDJxwoCPaRffRdYut7P/WUoYEOJBa4Nvn7QBqH
         Y0TQ==
X-Forwarded-Encrypted: i=1; AL+hErGGA8elBUOM13IhHtFAVRUt1RCsLSKt77/Ss0bal93gXUOOYag7cbSw9tQO4K8/oGy27p+Ah6SAsZw=@vger.kernel.org
X-Gm-Message-State: APuU4Z/c7ZV0CVbapGcXy4MfdUoy1cpCTySyjJv+MNDHkd90fK5YU/+w
	Ku45WBuCYyUtKLLIGKjKvC+hk7Rl8Ejf+v55t8NyM3zrmCJrAIalaXW2
X-Gm-Gg: AZFdTZf3jtHXpuooDkX+C0+uEYNrzQWo3qH5OOAl0MJ+Q7XbWWsAD071ZjpdPxw1uK3
	1V90eVODICEdcCQ1bchLk6DBtwHzqM79A4I+9AJJ/WwVZM6Hy4lq67alNH5qMn80Slbv6ZG5NiA
	cf7eYahsxj/nxSHKi4C+VodwXFsv3JBaoCKuGlPtIvknRlX5KphOzpMg4vDJJnDGIB43SBBlAkT
	BXinM3Z2IVUTE81su467Y+YfrluccXxgmikHL+vioheMHy6A19cZPUTtdEBk3OAK4ilArdMJlN4
	fFJcJeei7fXghTDs7xgtgOXaLGsTvFMrntnA5WyMFHqNRgM5QJay7LSHRy6puqjHcE7mfdvxOCz
	1HBJNvW0GBnzq6tp5wxmr52vcMq0oQ1FUCPhSzqeMObnn3KRVTMYViNQFDVaTL3OXU293WUFJcl
	pG3lcoVjYL04lJ37EzOfn6Jg1KK7DXhOazIcrSr/ziO8962n+lZt+AqH+E/Xh/3eQPLCPyqRTAf
	3wt4bmRrgqXlt1fgdhEONnbFQqjPIscIPmDpYPdh4Cvw5enf/wHdZDkpB7BLQ8oVPlxvBKaNiLq
	Qt4Ni/A2M6kMa4cMSFQGBaMe+Ng=
X-Received: by 2002:a17:90a:e710:b0:39e:6c68:fd91 with SMTP id 98e67ed59e1d1-3b41c96151cmr21685560a91.38.1796020614074;
        Sun, 29 Nov 2026 22:36:54 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40a878d50sm53822836a91.11.2026.11.29.22.36.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:36:53 -0800 (PST)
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
Subject: [PATCH v6 7/8] PCI: cadence: Use phy bulk data api to simplify the logic
Date: Mon, 30 Nov 2026 14:36:06 +0800
Message-ID: <20261130063607.294823-8-inochiama@gmail.com>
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

According the document of cadence PCI controller, it use multiple
phys for multi-lane setup, so replace the loop of phy operation
with phy bulk apis.

Signed-off-by: Inochi Amaoto <inochiama@gmail.com>
Reviewed-by: Vladimir Oltean <olteanv@gmail.com>
---
 drivers/pci/controller/cadence/pcie-cadence.c | 62 +++++--------------
 drivers/pci/controller/cadence/pcie-cadence.h |  2 +-
 2 files changed, 16 insertions(+), 48 deletions(-)

diff --git a/drivers/pci/controller/cadence/pcie-cadence.c b/drivers/pci/controller/cadence/pcie-cadence.c
index 0ac980249941..8ed2a679625d 100644
--- a/drivers/pci/controller/cadence/pcie-cadence.c
+++ b/drivers/pci/controller/cadence/pcie-cadence.c
@@ -179,39 +179,22 @@ EXPORT_SYMBOL_GPL(cdns_pcie_reset_outbound_region);
 
 void cdns_pcie_disable_phy(struct cdns_pcie *pcie)
 {
-	int i = pcie->phy_count;
-
-	while (i--) {
-		phy_power_off(pcie->phy[i]);
-		phy_exit(pcie->phy[i]);
-	}
+	phy_bulk_power_off(pcie->phy_count, pcie->phy);
+	phy_bulk_exit(pcie->phy_count, pcie->phy);
 }
 EXPORT_SYMBOL_GPL(cdns_pcie_disable_phy);
 
 int cdns_pcie_enable_phy(struct cdns_pcie *pcie)
 {
 	int ret;
-	int i;
 
-	for (i = 0; i < pcie->phy_count; i++) {
-		ret = phy_init(pcie->phy[i]);
-		if (ret < 0)
-			goto err_phy;
+	ret = phy_bulk_init(pcie->phy_count, pcie->phy);
+	if (ret)
+		return ret;
 
-		ret = phy_power_on(pcie->phy[i]);
-		if (ret < 0) {
-			phy_exit(pcie->phy[i]);
-			goto err_phy;
-		}
-	}
-
-	return 0;
-
-err_phy:
-	while (--i >= 0) {
-		phy_power_off(pcie->phy[i]);
-		phy_exit(pcie->phy[i]);
-	}
+	ret = phy_bulk_power_on(pcie->phy_count, pcie->phy);
+	if (ret)
+		phy_bulk_exit(pcie->phy_count, pcie->phy);
 
 	return ret;
 }
@@ -221,10 +204,8 @@ int cdns_pcie_init_phy(struct device *dev, struct cdns_pcie *pcie)
 {
 	struct device_node *np = dev->of_node;
 	int phy_count;
-	struct phy **phy;
-	int i;
+	struct phy_bulk_data *phy;
 	int ret;
-	const char *name;
 
 	phy_count = of_property_count_strings(np, "phy-names");
 	if (phy_count < 1) {
@@ -233,31 +214,18 @@ int cdns_pcie_init_phy(struct device *dev, struct cdns_pcie *pcie)
 		return 0;
 	}
 
-	phy = devm_kcalloc(dev, phy_count, sizeof(*phy), GFP_KERNEL);
-	if (!phy)
-		return -ENOMEM;
-
-	for (i = 0; i < phy_count; i++) {
-		of_property_read_string_index(np, "phy-names", i, &name);
-		phy[i] = devm_phy_get(dev, name);
-		if (IS_ERR(phy[i])) {
-			ret = PTR_ERR(phy[i]);
-			goto err_phy;
-		}
-	}
+	phy_count = devm_phy_bulk_get_all(dev, &phy);
+	if (phy_count < 0)
+		return phy_count;
+	else if (phy_count == 0)
+		return -ENODEV;
 
 	pcie->phy_count = phy_count;
 	pcie->phy = phy;
 
 	ret =  cdns_pcie_enable_phy(pcie);
 	if (ret)
-		goto err_phy;
-
-	return 0;
-
-err_phy:
-	while (--i >= 0)
-		devm_phy_put(dev, phy[i]);
+		devm_phy_bulk_put_all(dev, phy);
 
 	return ret;
 }
diff --git a/drivers/pci/controller/cadence/pcie-cadence.h b/drivers/pci/controller/cadence/pcie-cadence.h
index 4a96e1869e53..3cde29592331 100644
--- a/drivers/pci/controller/cadence/pcie-cadence.h
+++ b/drivers/pci/controller/cadence/pcie-cadence.h
@@ -274,7 +274,7 @@ struct cdns_pcie {
 	bool			             is_rc;
 	bool				     is_hpa;
 	int			             phy_count;
-	struct phy		             **phy;
+	struct phy_bulk_data		     *phy;
 	const  struct cdns_pcie_ops          *ops;
 	const  struct cdns_plat_pcie_of_data *cdns_pcie_reg_offsets;
 	int				     max_link_speed;
-- 
2.56.1

