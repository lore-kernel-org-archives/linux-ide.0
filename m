Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989242;
	b=0LsiwmcZaNkpkzzsnMY1E3g7YMUDG8kwVW9/UGF8iMGSUt+PSSWo6UAjEDXF3mTRVdN6
	 KHfDsA6c+tx9VdQ+QCTEQARRgT6Lj56xEfVrr4DFAYloD7ocV17yO6s5DASTFiyyc5nxg
	 gps1FbpOaSEhQRs7BsjBib6EtveoULoS2hfBM2t6LI3KJxzAOk4K4j84U+VpJ62jYXTtW
	 5uNHOaInxcn3WSpP5y2hrphB83tq7qJMAvdfKMIijNyAyT0ntuNzKJX0yPYh+ulwzuL60
	 ga7f3DcfI5O1r+O8qlTaU4iE/ig7rP97lHyHsXWiGNuWCdR290QNlrgFw/LLg6XKOeg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989242;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=zUkvyn3tEAG9Zc7jqZpQ0ZomVtIQuePjMyzQWceVxFo=;
	b=VOO8igK21FaiBdgSOcdo5YKHbR2ZcM9/ekAIAB/FsLslOoc7nbyYeW57cH6uQWuX/0ly
	 3cixlPo2JSYhBOAOvmn8vulR1j4BoPaageQRwnTuWvqZewXWaydQjP0WGhgzuhiXISBgq
	 WueQCKYq/nhxPd3d4EKRdPrMGtBxOUXSHkLlcJ44rM6pCOqYOQzei0GDmHdI09cqNS5aD
	 DdQ/M7AQa6HEk57nqEVBoYrWRYYERdoErYfxjPJnmKitv5QPjCsY5AkEyjWIo9XVikfur
	 D7sEgj5tdv3FHZzMLrQvWICIi3P86XCbq+y+as0/kQ8wcPn6Hv5/Pq+71y38TtKZFCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BnO/KrXA";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2323D606A329;
	Fri, 11 Dec 2026 11:40:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BnO/KrXA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2F0651F00A04;
	Fri, 11 Dec 2026 11:40:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796989242;
	bh=zUkvyn3tEAG9Zc7jqZpQ0ZomVtIQuePjMyzQWceVxFo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BnO/KrXAawBcbFRb/MOmgR1oF2llsFLeZum50mkBp/qnQCdZZrQgAXY/sTVZe7is1
	 wd+eGEILdcMFF5aTkoHas+cqc6J2FHiitPFlpqKiAkZ5sOVe+VnSRWFMUYOVThHOvV
	 WPIbsBD6MpJVGPg3EjSmI3m/zdYmelxtiimk1Xb1hgyoMMn08cA2G+ktBXc+yKLA7I
	 hg50RYEeqvskx6u8EzwUePGKda72RAP2wpWoG2mHlMyj/crJsP+Wz0zSLPQo9tgS5k
	 ATWuamhBO5RNBkLD9IOeRhBDKc+ju6QaOs4tPQoO22I+CaO2X4qGWnVWRBc7OvliHZ
	 IVw8ggZ6ZQBhA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	Patrice Chotard <patrice.chotard@foss.st.com>,
	Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	Francesco Virlinzi <francesco.virlinzi@st.com>,
	Alexandre Torgue <alexandre.torgue@st.com>,
	Tejun Heo <tj@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-ide@vger.kernel.org
Subject: [PATCH 8/9] ata: ahci_st: Resume host if asserting power-down fails during suspend
Date: Fri, 11 Dec 2026 11:40:19 +0000
Message-ID: <20261211114020.3542807-9-lee@kernel.org>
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

In st_ahci_suspend(), if st_ahci_assert_pwrdwn() fails after
ahci_platform_suspend_host() has succeeded, the error is returned
without resuming the host.  The PM core then aborts suspend without
calling st_ahci_resume(), leaving the AHCI host stranded in a suspended
state.

Call ahci_platform_resume_host() before returning the error.

Fixes: 761a8c2765df ("ahci: st: Invoke AHCI Platform Suspend/Resume")
Closes: https://sashiko.dev/#/bug/linux-15a09df7-d72d-4398-bee6-995947513768
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
Cc: Patrice Chotard <patrice.chotard@foss.st.com>
Cc: Damien Le Moal <dlemoal@kernel.org>
Cc: Niklas Cassel <cassel@kernel.org>
Cc: Francesco Virlinzi <francesco.virlinzi@st.com>
Cc: Alexandre Torgue <alexandre.torgue@st.com>
Cc: Tejun Heo <tj@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-ide@vger.kernel.org

 drivers/ata/ahci_st.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/ata/ahci_st.c b/drivers/ata/ahci_st.c
index 7192769311f4..2b585f81c4d7 100644
--- a/drivers/ata/ahci_st.c
+++ b/drivers/ata/ahci_st.c
@@ -198,8 +198,10 @@ static int st_ahci_suspend(struct device *dev)
 		return err;
 
 	err = st_ahci_assert_pwrdwn(hpriv, dev);
-	if (err)
+	if (err) {
+		ahci_platform_resume_host(dev);
 		return err;
+	}
 
 	ahci_platform_disable_resources(hpriv);
 
-- 
2.56.1.987.g2ec0ab4260-goog

