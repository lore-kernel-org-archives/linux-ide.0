Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796020600;
	b=art2eH0w5vtZpJTq1CMxUue6/WxhXLCr10Zbq5Rro13pbnrAsuttfWd7UKFyPr5KSJ/U
	 2fI+EpMIrpfK2BReVHLKUiacJ3SmraXde80bo4BBCcjopT70jWlcQh5Ek4NerwZYaU5fp
	 EY2YhGDZfOA1hYoW/iKfnAy2tTVBrlFeNO6A1iprnbQgqHqjp1u0gt5y83oM01brXRR3n
	 fQI5lLxBzMHjcNR0W7buPHeIWo+ejoW9aMe5pZ0mVg+nOSSlFpSkxMbgrl94hTPOzgpRE
	 OyPvSFgQCCKkt18QmY2dTwZlVCrhIfM16/BZ8BgTVRpcRr1XoI0meXfX4ZwEaj5ALQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796020600;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=37Yw/Yh5Rz5Fzq741ubEI/Rr+lL1nn4+JbSz5DFAcwM=;
	b=lXLuWzYMjqVLK+DLIIVHEVKkxj9tP0boDlDIlmvyOC9oosj2bUNxt0rapvoxeIhQvxrg
	 3bGqEnAVNtMtNERbuuQT1TDO+4SJ890OrvWUAdB3agls+TTzi4JpSCRE0w4OqC4VJJ+we
	 obvqBofkcWcSb91G8wmZOUTRweZsVIin9V22V6ewin02+jXDu8bWVXuV0W/VAl3LF/BSJ
	 TLsqT+1b/2+VnwKluPvxz3WByGmqR0xsgWQTLJm40btSCeWuNHl0B9GbyIrhpmxp8PapP
	 1OghnB9WWyvrnouXPd2T8LUejZCfKFliQkYTs+iw5X6UDLw3V5CpsgnjdRxWX/BE4cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FgYdMJa5;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDDB8606A6A0
	for <linux-ide@vger.kernel.org>; Mon, 30 Nov 2026 06:36:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDDB8606A6A0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FgYdMJa5
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cdb1199bfd8so4626496a12.1
        for <linux-ide@vger.kernel.org>; Sun, 29 Nov 2026 22:36:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796020599; x=1796625399; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=37Yw/Yh5Rz5Fzq741ubEI/Rr+lL1nn4+JbSz5DFAcwM=;
        b=FgYdMJa5pyiQzWpEgX0lCj9/E7rz8gJlEqU9wwWZpRU9IF5fM+McdzbkVRm6asEeeD
         QUccAjl9kDxJptrEiFmxC6tcWRXWI/V2MvQoCGPPnVFRO/Gm0V/xlkc4ZA1uT36HIHqu
         RXZD/HSDAEfpClas2EYqK+i/ylcffOeSfRSursOo8GFJMMemOnk5XTgI7X/nUFVyYVCf
         0X4U+GuPu7rYJq2jB2FfawZBbhZbqbYTsFED3nfTAL5ZZDtYH6wu93ccV7MKAF5gAVN7
         JvxXgco865WVU4R8MiW2isTW7hy4172hUybaKeFsTGHuBo1mf5OE+UDhHw54f9A8ozCQ
         Zz2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796020599; x=1796625399;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=37Yw/Yh5Rz5Fzq741ubEI/Rr+lL1nn4+JbSz5DFAcwM=;
        b=uA+QLAxuoA/gn46p7OnOVTIa50PZK3S/vx9mDl1URDAYJ9b55p/sGKXhdzVsoJpGjd
         TiixUvmZa5nLVmHXO/j3OM1B8hsHQ4W4D9AZhVTPkpIbJ58U7nU+4SzJt+GRZKA4wr+e
         BhF84hhScVgOcZSpJ2dZkPeSJN+cgfd0HMDv0xbZF7LWwZyJGToxJRcDcO+1ORaryjD/
         8yekCIb0hWV1ANOTE3lgbzOiDw5YiGdHu6FDrEk8GwINv766AJuEWKa5Nniiz7Px+3Dj
         LciqWeuEQCiIEMi3kuBZStHoUkNq8F1u7TyhQoDjLEtI+1ef55KjDwh/Sl7E8yCSA9vL
         aq5g==
X-Forwarded-Encrypted: i=1; AL+hErGEFrpzCbav/rWUtDBIWgJEqj1eBZXcSC9ixwvxXyPbJicROCePCse3KXFLt56GNqSRh1HPddbyn2w=@vger.kernel.org
X-Gm-Message-State: APuU4Z/twi8haMfxkjCbav4eu5W20CgV00GVQWcM8qxclDwFwZNhdh6S
	8G8DLEssBI8e8llABZ8+YSy9sS25bYpdg+gzmQ64owf3SCd0E5ROXtHm
X-Gm-Gg: AZFdTZePn7r/9QQ73oEtdmUT1Pmhnv+9pq9K26Dp1GRJ3hr1CJurtn8JorucaxPerV6
	E+B1lxEVIRkNnady7DijaVE/2U/mV+ysxPQttpOx/vVYG0aRVsVpVOVShcB0NpEY4Lvd0TNCBzj
	m0XKzuOiF2YNqgrg0YwvZsaiu9BJKtsLNVETIpiXAGK/smcQxO9ylCVgzfDE8eNGqq8BRNPe461
	zaB9NyY3wzz8QuIz+ahpt32hA2axKqAv+1nZKHs66JVKDJZZZF2LxHthaZr1x2PdZCzx1gsSJYK
	7sNYX3MFDFyOsp84BZkz0bAfGskykSZjamFfa6lvTdVXClCwV98Web420nc6nOxV6oJRRjb2Kdd
	G3BCQBxncZRCwv/H7qGjMGPN1MkkbxxruhgoqHrCIc+ghuQKWYe+MMCkzTLl8xUAoqGnVlFzYGk
	iR6IOgYYVLD2KYdbGID9WP8pwSNJRo3edourUBpe/ClKtmkJbB2dD3ipp2Locme9JSaeR3goaHr
	sjb6k2Uq3ruB2vUhUIfYPCU13Yu4UoDuoFHjYjMX6xSxQbMRiq5EFrgYYGLgxNE+uN4zLlMf+7m
	8CPOQzUjV0aw+u7QVq22kwl+qIM=
X-Received: by 2002:a17:90b:17cd:b0:3b0:bc3c:3e7 with SMTP id 98e67ed59e1d1-3b41c8ffaaamr30984592a91.10.1796020599191;
        Sun, 29 Nov 2026 22:36:39 -0800 (PST)
Received: from localhost ([2001:19f0:8000:4ce8:5400:7ff:fe0e:e6b2])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40578d771sm52540533a91.1.2026.11.29.22.36.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 22:36:38 -0800 (PST)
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
Subject: [PATCH v6 3/8] phy: core: Make phy_put() ignore NULL and error pointers
Date: Mon, 30 Nov 2026 14:36:02 +0800
Message-ID: <20261130063607.294823-4-inochiama@gmail.com>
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

Add NULL and error pointer check to the phy_put(), so it can ignore
any bad and empty pointer, this will simplify the release handler
of the bulk data API.

Signed-off-by: Inochi Amaoto <inochiama@gmail.com>
---
 drivers/phy/phy-core.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/phy/phy-core.c b/drivers/phy/phy-core.c
index efbd7e139dce..5004d28b167a 100644
--- a/drivers/phy/phy-core.c
+++ b/drivers/phy/phy-core.c
@@ -780,6 +780,9 @@ EXPORT_SYMBOL_GPL(of_phy_put);
  */
 void phy_put(struct device *dev, struct phy *phy)
 {
+	if (IS_ERR_OR_NULL(phy))
+		return;
+
 	device_link_remove(dev, &phy->dev);
 	of_phy_put(phy);
 }
-- 
2.56.1

