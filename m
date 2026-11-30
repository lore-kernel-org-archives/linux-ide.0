Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796020611;
	b=lNxKYXDffPsfNEA90mT/j6HW4TP3mrPGBJSNwJ8Cu4VVJcUPDQoFECcaN5f+Mtf3eLaa
	 90ICJ8e0TI4oz2B5DZ98RJOTomkYB16Wx6bCWgNRRETLzK4kluQnav6Dnob1JD46tAWlH
	 2P1/coWWTMkydQpQjmm3xiIdqrRCZc8f9W7DLbGFFungqI3JkoG9M3DsVMUszBZpSl+51
	 JNeIK8KKnyoh/oE28N1fTnJiP28ClGI9yssjUSkiFPIMRWJGEbQc8sRuJnL6T0aWvK0oX
	 RZ6ydSAzFtCP71XBpX/qePTWTVr2QB2yfNMwx2o5XiVLIDGZjhI2PxC1xcSAdEyLNzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020611;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8nVYNqWkX9B8q1VXFmAqMBglKtn7e9sgPnXzNcnQxKk=;
	b=1K97dpVwV5OGEzXEft3ralpZrv1Spd7K8PdulIAgc+Jvcf9w7mwOrCdRHbchu+4DE8CZ
	 4cJmYFsDV7gAJXvpcvxj+b+q0oZndoeERVl0HBgsljJanbEcM4NdLcO16zQe4Ubeafcqo
	 oLt0fPk9WbqpoFXbCB/f/NAsGC5DY+90Sj7FjizuyNM14ftztJt/JAQO5Gi/iq37CXF10
	 4wfPBTj43S8pE2viXX/tEtlYQVIRA8jAGi2k9f24gNRp1C19vG20HWLCo+XzrCFbtgv8L
	 zxbNfEe7QzO/DyYG9ecuYV0n2xw14eZNzlJaGeacjtua7Q8kPUjYgQ933U/1SFA0+Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HpanDMz3;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CFD8606A688
	for <linux-ide@vger.kernel.org>; Mon, 30 Nov 2026 06:36:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CFD8606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HpanDMz3
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8a06e79e152so4794054b3a.0
        for <linux-ide@vger.kernel.org>; Sun, 29 Nov 2026 22:36:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796020610; x=1796625410; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8nVYNqWkX9B8q1VXFmAqMBglKtn7e9sgPnXzNcnQxKk=;
        b=HpanDMz3gG6K+hRqeG1ret29+FaGDnyitCKWC2cyJDdTs0zxKcpwW/tCy/65j2d23w
         v0gZKwSuM049VOzabKwTcPSDIJMydmWt2szSnK8biTFVwgkqTgFADgQQ+nDipw/22TdB
         tDiHQA4V7gaT95/wX9U3m3dIMLf7pnNDM8TFO9Y2WzEu4DkKSahTedGcduv0o4BUXAVo
         r3NUGEmgORcHLPfDS3jXJuzNGL9Nn3Al2OMq/KTTNOQSFQDNviEWQCSHKnKgLh35+Hp3
         4MGKO8/AsUBdvNyQTl02wkkkLZk/hAfjc+JkXpKL9yT65OSdSQ4aem/pKbeOIapE/wkQ
         9BwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796020610; x=1796625410;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8nVYNqWkX9B8q1VXFmAqMBglKtn7e9sgPnXzNcnQxKk=;
        b=vRYarEERiWPm46+9STZbbeghRvuxxcB97+Hc+YrJA4ToCaBLqXvDs9nq6t4ZTVGGno
         Qe6bprpLh62vP9IwG690oa/wCDOUmNv9i6Ol7AtqAcD3es40to8UNXzg3/hslEOkt0jc
         gnBLdQFd+4zoQU4k4AzpZBjqvlE7zK250Ev0Jy7ze9FoWjNxROvek8tfdYkRxXjgWgfY
         H0L4GAePBXSh2G5sIcnnl+KpZ7dHjULDwTjK07kuavupHWYgOqqLJCQ34RySAqqYQ5oR
         kp4K85XEv3+1HmXKnkjAV3iwb8GQFZU7D0+0cHogUSEPOtYr9nLKP513rLO0EoAbjNCV
         /JzA==
X-Forwarded-Encrypted: i=1; AL+hErES7xEnEKFKHXMLbyTPwYdpG0TYobUVa5xaTqcJOewOTlpiwMS8qZPv5CzXsbvjk5/ICyItEnXE0jI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/yDtoDA2Gy5NRvmlx19QUc/7YVGnOmZH7nvE3R57eCbMG4vzfU
	CPkjaJ0NLl4r6WQ7k9bQKKicGB+iaqYvUQLwCZBnDUcU60vG7Wcn/Lfs
X-Gm-Gg: AZFdTZcAzJUvIb7oX+KfDadgSG4YM+ExiKtv5KGBKBmoobWrHeV9D1ATh148L16smwF
	kVv2pO/z9Q9sn/QRkRI8Kac5hx7jjgdNthIGIWGxiSnIxRuSVTr9ckycIu0bniJ9dWsL/Rj7Yik
	6r5O4BNjEMhBNrRm/FfLsmb4arBobnUTAcO2OAQ73tRfocvzx7jVpkmykyPt/V63idQWsapGOEt
	EHZXdm9qKIwDIn8Z7gWM2dKvo1qi6YnUvi5r4LX2aBVQmInSPnx9o6trKbYAYIn5NbKcuriQB/A
	JY+OktsbfW7Uydq5CebmNUsfUg8FFUt6uKzgVOgwkntCgeDsxPYvGN2gLrn+nBOAGto/g6ncZ63
	TEnZUy4Mp7tavMxNpQcu5gJAMnYC9SDNrIkApLgNcUNzIuqFGHjL87TXH3aF5XvzRcFosysV4Sn
	au/FXKAJe9E8y9RIeHQl7RdkOHC6tg0FOo0yMStE5U/XskveYV0eIl/NoAQ56pg7bq+RgoMV3s/
	cx/IfqcCw/lxOP06lKG7EdYWRdV95bqyAH3kO5wMtUnLO6zV+P5YZUf0IUA0+G5xDknk6fR1JqD
	zxd1u1ZYoHc3mAYCToIidAOFcS0=
X-Received: by 2002:a05:6a00:f8a:b0:8a0:20e0:b11f with SMTP id d2e1a72fcca58-8c87bac549fmr26142333b3a.20.1796020610400;
        Sun, 29 Nov 2026 22:36:50 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8d3ba36fb92sm4371208b3a.46.2026.11.29.22.36.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:36:50 -0800 (PST)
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
Subject: [PATCH v6 6/8] doc: phy: Document some bulk helper functions
Date: Mon, 30 Nov 2026 14:36:05 +0800
Message-ID: <20261130063607.294823-7-inochiama@gmail.com>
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

Document all newly added bulk helper function, it can be used to manage
a set of PHYs automatically. This is useful when the driver want to
simplify the management of multiple PHYs.

Signed-off-by: Inochi Amaoto <inochiama@gmail.com>
Reviewed-by: Vladimir Oltean <olteanv@gmail.com>
---
 Documentation/driver-api/phy/phy.rst | 40 ++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/Documentation/driver-api/phy/phy.rst b/Documentation/driver-api/phy/phy.rst
index 0865c2e94eec..512bf8bc7471 100644
--- a/Documentation/driver-api/phy/phy.rst
+++ b/Documentation/driver-api/phy/phy.rst
@@ -114,6 +114,12 @@ it. This framework provides the following APIs to get a reference to the PHY.
 	struct phy *devm_of_phy_get_by_index(struct device *dev,
 					     struct device_node *np,
 					     int index);
+	int devm_phy_bulk_get(struct device *dev, int num_phys,
+			      struct phy_bulk_data *phys);
+	int devm_phy_bulk_get_all(struct device *dev,
+				  struct phy_bulk_data **phys);
+	int devm_of_phy_bulk_get_all(struct device *dev, struct device_node *np,
+				     struct phy_bulk_data **phys);
 
 phy_get, devm_phy_get and devm_phy_optional_get can be used to get the PHY.
 In the case of dt boot, the string arguments
@@ -129,6 +135,21 @@ Some generic drivers, such as ehci, may use multiple phys. In this case,
 devm_of_phy_get or devm_of_phy_get_by_index can be used to get a phy
 reference based on name or index.
 
+The bulk helpers are useful when a controller operates several PHYs together,
+for example the lanes of a single PCIe port. To get a set of PHYs by name,
+the driver supplies an array of ``struct phy_bulk_data`` with the ``id`` of
+each entry set to the corresponding PHY name. devm_phy_bulk_get() returns
+zero if it obtains all the requested PHYs or a negative error code on failure.
+The driver owns the array and keeps it valid until driver detach, when the
+PHY references are released.
+
+When a controller needs every PHY listed in a device node's ``phys`` property,
+devm_phy_bulk_get_all() obtains them from the controller's device node.
+devm_of_phy_bulk_get_all() does the same for an explicitly supplied device
+node. These functions return the number of PHYs listed in the node, which may
+be zero, or a negative error code on failure. They store the allocated array
+in ``*phys`` only when the return value is positive.
+
 It should be noted that NULL is a valid phy reference. All phy
 consumer calls on the NULL phy become NOPs. That is the release calls,
 the phy_init() and phy_exit() calls, and phy_power_on() and
@@ -149,6 +170,14 @@ The general order of calls should be::
     phy_exit()
     [[of_]phy_put()]
 
+After acquiring a set of PHYs with a bulk helper, the order is::
+
+    phy_bulk_init()
+    phy_bulk_power_on()
+    ...
+    phy_bulk_power_off()
+    phy_bulk_exit()
+
 Some PHY drivers may not implement :c:func:`phy_init` or :c:func:`phy_power_on`,
 but controllers should always call these functions to be compatible with other
 PHYs. Some PHYs may require :c:func:`phy_set_mode <phy_set_mode_ext>`, while
@@ -172,6 +201,12 @@ PHY framework provides 2 APIs to release a reference to the PHY.
 Both these APIs are used to release a reference to the PHY and devm_phy_put
 destroys the devres associated with this PHY.
 
+For devm_phy_bulk_get_all() and devm_of_phy_bulk_get_all(), driver detach
+releases both the PHY references and the allocated array. To release them
+earlier, use::
+
+	void devm_phy_bulk_put_all(struct device *dev, struct phy_bulk_data *phy);
+
 Destroying the PHY
 ==================
 
@@ -221,3 +256,8 @@ DeviceTree Binding
 
 The documentation for PHY dt binding can be found @
 Documentation/devicetree/bindings/phy/phy-bindings.txt
+
+Missing Bulk Helpers
+====================
+Currently, only a few bulk helper functions are added as they have users.
+Functions not upstreamed can be found at https://lore.kernel.org/linux-phy/20260904083709.425893-1-inochiama@gmail.com/
-- 
2.56.1

