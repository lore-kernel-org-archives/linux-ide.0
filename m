Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796020593;
	b=SGUMBH/d6tnf/+SJ9WsbF5CxYAs+EscTcmND8NMCLstwTuR25Pq+iASKJWTNlYvf/dA+
	 nPGf+S04f95JXPk6eZDdTrt4QnP+smmdi0HxWyGk+w8SgT/Fv6SrCpcAbGs9KLP6DUcq1
	 xYNLcleUIIWlGQLhUaYNo/kR87j5KkhOvsDWm6NgaYjZjeY4YY5bb8O67x5kLCK34QoN/
	 GL6xVSJZrFq+UH9bYxm+HeuNJBD150obKnwDwoebxlGUY9rk0/wAksB0VS5HlYSDC1Y15
	 1vqe97IoOvE6InYWYPnxYS/5n/jCrLQxijDnpUSmJpXvZ+1bMpDQ4TCqjF8H0WpLS5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020593;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=v73lnBxXLvBxSu7XkVP0pFYU3Balrjs//m2fQ2pstrU=;
	b=vOSLWpLJQ352+LDTSyHdHVnzseMJRjPGHXOCW/Qwmx4glu9sNX+0AVblD7hAS5ZxcGgg
	 S7svpydO1jvc5drsgHB2v48xvbk84NrNllPBNvNkfgayKNGLr7cTLZG4BwSnz+PCjmw8C
	 I6oORh8yubwqsXkHRLCuchGbD1zFhqnvbe61uj5mIdWTNDIdU7PIuNXrjxWakgktJ+pU7
	 Ej/6dub1Z/RL2X0Y3LGg5sUmlWbSTQl8svln1Hv2DkGr1nP66hB/9BAC+PiTquVv0C5PK
	 vl2WMJDH3HdJsoDbATor5HLbL1BrJxZFICsOkJLKC9C6xLjbXEkmgKgmi0acSCJ2xEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qlo+drKt;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD032606A686
	for <linux-ide@vger.kernel.org>; Mon, 30 Nov 2026 06:36:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD032606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qlo+drKt
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-cddc250d815so3787429a12.2
        for <linux-ide@vger.kernel.org>; Sun, 29 Nov 2026 22:36:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796020592; x=1796625392; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v73lnBxXLvBxSu7XkVP0pFYU3Balrjs//m2fQ2pstrU=;
        b=qlo+drKtWPQ/Un9EMwzXiRESzjY00U/3bBge2DR8mGTvaluhqQuZd3rKzAjX5rzQv1
         fo25WnLCHSWf62RB9bfDN+NlsC1O3CVOYfscYBWER7amg50U6fKoGcDdK9JMHnH+z6On
         tJUhxS92QGbeotxSkHxPDCWUvRD1ipCj5PNbb1UvIkfObCTvgAYyx5gkirefyAQNtAbR
         Tzsyzs4K6R9lsN2KwYb7kCpsKzaQDhhELvsgH0J+X9Dm/4uycdJ99haTz4QdWj7eyQjx
         RH24Vk6tleFC3lW/KLAFpbmA70IwTb8GSBn1dR4Os1sWztlXWcCGfECkgOnk7+mROhBQ
         i3oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796020592; x=1796625392;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v73lnBxXLvBxSu7XkVP0pFYU3Balrjs//m2fQ2pstrU=;
        b=Q0sVIXkVPZGvGe9zo9v+Gi1ZvknTIcGOOoDdlzqTxt28uq27lvOhohgUDpmaXYt4ym
         Z/ExQ1KjVnN5bj3ea4DOTm5IlLF5Ka4MPCz7y/Bti3rCBHG1R3N1lkiMg/48Q7uqjZJq
         GjpkbkrjMlboLUHlXV2gwsOW57/Z3hRXscMZViZLS8LiCeBVVYMZI/gtGPM6o+korH13
         3VdghIXdPC2Vmm0wnNQSPOGVJw1CUFfYtU4G6eiamCL9oYHosRL8i+9pdfEot5STo9+Q
         ETxEz1u8NAWsu7D/6WXe6cqPzj8wAtUh4fVH9ngQXYiQmr8QYgcH+UsLWXdB8nRkAmZg
         TbJA==
X-Forwarded-Encrypted: i=1; AL+hErGWR42NbRjs+/8roxVazKLeu3hL8qzMLkRbVcCYAD8j45xYO5k8VDxyb6Z3OcwYP3wbojTFJRIYFgg=@vger.kernel.org
X-Gm-Message-State: APuU4Z/sjyR6l0boEUnDNH7Xcodrdg2SQJOheb+lysTVLCELzfZ/5NC6
	CzoTXCi336wcePXYSxMza90TVu9KPnegwwuit3yYv7/AqxcFV68Kdb7m
X-Gm-Gg: AZFdTZdcSIH51t9R/7Sc3S+TyYpb7021O/Lrn+HNDG7yPCVBhKtdTTo4dnLHYPz4efm
	3zT+9FTWrxpuYAG5hyefjNiqYUhal0OpUpIpeOxZiRQquVPyUmJLvLETzhG8XvNcp4S0tS8voBv
	sba1YDKQJwt8NaZkpEvKwXgJLPsM6qd4Ss0upQrQ9jpONUxixVDoAWtw2J2VyAoce3lPabeJkME
	1cX4vx54W7xqngGKg/5tuSSrjj05H/gIDss/BDecjCcPjYB8+UfB/y8Q4zCcpM+A2oZhft9IPHu
	gkk3IhyrtBx4mlUe1OvOmznJeS3UTx1WZ7+BIYwxTsL2q1RpU80IsRcuHGgQ5MiTP82XFg5xrWc
	xCU4yaSrg9L6SLrmsRMyaoprM3wENMpFY7G/DlCV3WwkfNc+Ony+tydgsMppMonDawwtEToXUmP
	j5p/nyTuKLNBYgyNf/f4QOq2v8BaFnfON93N8yIe6w7xwjlXOegb6yc3sTF+76E1gOmZZK+B4ly
	Ne0UmNElOzEoM9S8g1rBUqSEI3run18+hD1/Elp9Zf2ROpj4RYPUV4+pDJLBl/8535ReGxT9ogB
	jb9McSaFMxCa/9H26sYpGa0NRBwtTGDkGp5BnM/yANMpWcK2
X-Received: by 2002:a05:6300:2201:b0:3eb:b9e1:4341 with SMTP id adf61e73a8af0-4014ed57644mr34522094637.67.1796020591936;
        Sun, 29 Nov 2026 22:36:31 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87077fe3fsm17596096b3a.4.2026.11.29.22.36.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:36:31 -0800 (PST)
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
Subject: [PATCH v6 1/8] phy: core: Add common helper to add phy phandle device link
Date: Mon, 30 Nov 2026 14:36:00 +0800
Message-ID: <20261130063607.294823-2-inochiama@gmail.com>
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

It is very common for adding a device link for phy phandle
for device managed phy helper functions. So add a common
helper for future reuse.

Signed-off-by: Inochi Amaoto <inochiama@gmail.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
---
 drivers/phy/phy-core.c | 46 ++++++++++++++++++++++++------------------
 1 file changed, 26 insertions(+), 20 deletions(-)

diff --git a/drivers/phy/phy-core.c b/drivers/phy/phy-core.c
index 597e6b234f5e..b7550ca37e66 100644
--- a/drivers/phy/phy-core.c
+++ b/drivers/phy/phy-core.c
@@ -606,6 +606,27 @@ int phy_validate(struct phy *phy, enum phy_mode mode, int submode,
 }
 EXPORT_SYMBOL_GPL(phy_validate);
 
+/**
+ * phy_add_device_link() - Associate the phy with the device
+ * @dev: the device consuming the PHY
+ * @phy: the PHY supplied to @dev
+ *
+ * Add a device link with @dev as the consumer and @phy as the
+ * PHY supplier.
+ */
+static void phy_add_device_link(struct device *dev, struct phy *phy)
+{
+	struct device_link *link;
+
+	if (!phy)
+		return;
+
+	link = device_link_add(dev, &phy->dev, DL_FLAG_STATELESS);
+	if (!link)
+		dev_dbg(dev, "failed to create device link to %s\n",
+			dev_name(phy->dev.parent));
+}
+
 /**
  * _of_phy_get_with_args() - lookup and obtain a reference to a phy by of_phandle_args
  * @args: of_phandle_args to the phy
@@ -805,7 +826,6 @@ struct phy *phy_get(struct device *dev, const char *string)
 {
 	int index = 0;
 	struct phy *phy;
-	struct device_link *link;
 
 	mutex_lock(&phy_provider_mutex);
 	if (dev->of_node) {
@@ -833,10 +853,7 @@ struct phy *phy_get(struct device *dev, const char *string)
 
 	get_device(&phy->dev);
 
-	link = device_link_add(dev, &phy->dev, DL_FLAG_STATELESS);
-	if (!link)
-		dev_dbg(dev, "failed to create device link to %s\n",
-			dev_name(phy->dev.parent));
+	phy_add_device_link(dev, phy);
 
 out_unlock:
 	mutex_unlock(&phy_provider_mutex);
@@ -912,7 +929,6 @@ struct phy *devm_of_phy_get(struct device *dev, struct device_node *np,
 			    const char *con_id)
 {
 	struct phy **ptr, *phy;
-	struct device_link *link;
 
 	ptr = devres_alloc(devm_phy_release, sizeof(*ptr), GFP_KERNEL);
 	if (!ptr)
@@ -927,10 +943,7 @@ struct phy *devm_of_phy_get(struct device *dev, struct device_node *np,
 		return phy;
 	}
 
-	link = device_link_add(dev, &phy->dev, DL_FLAG_STATELESS);
-	if (!link)
-		dev_dbg(dev, "failed to create device link to %s\n",
-			dev_name(phy->dev.parent));
+	phy_add_device_link(dev, phy);
 
 	return phy;
 }
@@ -982,7 +995,6 @@ struct phy *devm_of_phy_get_by_index(struct device *dev, struct device_node *np,
 				     int index)
 {
 	struct phy **ptr, *phy;
-	struct device_link *link;
 
 	ptr = devres_alloc(devm_phy_release, sizeof(*ptr), GFP_KERNEL);
 	if (!ptr)
@@ -1006,10 +1018,7 @@ struct phy *devm_of_phy_get_by_index(struct device *dev, struct device_node *np,
 	*ptr = phy;
 	devres_add(dev, ptr);
 
-	link = device_link_add(dev, &phy->dev, DL_FLAG_STATELESS);
-	if (!link)
-		dev_dbg(dev, "failed to create device link to %s\n",
-			dev_name(phy->dev.parent));
+	phy_add_device_link(dev, phy);
 
 out_unlock:
 	mutex_unlock(&phy_provider_mutex);
@@ -1059,7 +1068,6 @@ EXPORT_SYMBOL_GPL(phy_get_by_of_node);
 struct phy *devm_phy_get_by_of_node(struct device *dev, struct device_node *np)
 {
 	struct phy **ptr, *phy;
-	struct device_link *link;
 
 	ptr = devres_alloc(devm_phy_release, sizeof(*ptr), GFP_KERNEL);
 	if (!ptr)
@@ -1073,10 +1081,8 @@ struct phy *devm_phy_get_by_of_node(struct device *dev, struct device_node *np)
 
 	*ptr = phy;
 	devres_add(dev, ptr);
-	link = device_link_add(dev, &phy->dev, DL_FLAG_STATELESS);
-	if (!link)
-		dev_dbg(dev, "failed to create device link to %s\n",
-			dev_name(phy->dev.parent));
+
+	phy_add_device_link(dev, phy);
 
 	return phy;
 }
-- 
2.56.1

