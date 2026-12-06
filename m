Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796585268;
	b=DOF8SRvgtV8QUSQIhIzjj3R/O4Q7aG8bq1SEDSo6fy/T2W35JDwLpRhcA78Z9emwFUll
	 EUOMRMiI+AOmKV58maIepmRT0ZQjvTI5Wu7EFF5OBQ9Tm8NDzQm69tQ8+d9uFOBQlYrHB
	 Jrxf5GF+c4QP+aU61/qutQRfNhuBUUmV4tBOT3eaJXlB18Wb1kYZ4/c3+EU2obsdI5AkH
	 FU1DfYLhX5pZonJe1HuzHDc0tXqeLYsFVyTZpDJri/vJaO/WM9ujK/8Da+Q4ZvFuGrq/Z
	 S0wxUftw7Xwy6zXclRyoPYMDxckZfMpl+RIo4yxyGrhEvufjxq5PjWylPb6t2kRkCPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796585268;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=mIP/CwoBV77VM2Op1OQaWX53iKZkwmKi050TGcSEF/s=;
	b=U/ul8K1fz6Ec4pjn/kITDi02HMOxElzvvrfyroKG5B34KtiSDz3fEmE+PrDBWIngVcuc
	 WUcxSKSyoyCKAyhFGCFGz7wfkXdlDtQHfHsRBCEV7yH8+SC1pM4a8Cjkp301QXGPDrejv
	 EH6JscEyVJzCvWaKE7VankzHC8DVg2S2s5Lq39goBjEBPW0D8Akv0P6YVz+W8+nZG78R4
	 wbMvdcA9N9Ze4CoV1i4SIZTZhyitdk/r1CBsoyraBKqz7MRhroiYQeIomHhj4SvjebCOk
	 SAhRC+QrZr8KTRQYzsCwc50UbXf/3LitEAxgQLCflTPgNPhMZ/UpyD4iGB2oVfgvsXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=joshtriplett.org;
	spf=pass smtp.mailfrom=joshtriplett.org;
	dkim=pass header.d=joshtriplett.org header.i=@joshtriplett.org header.a=rsa-sha256 header.s=fm1 header.b=H63ac0N8;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Vi8sSfpX;
	arc=none smtp.remote-ip=202.12.124.151
Received: from fout-b8-smtp.messagingengine.com (fout-b8-smtp.messagingengine.com [202.12.124.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D08A0606A324
	for <linux-ide@vger.kernel.org>; Sun,  6 Dec 2026 19:27:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D08A0606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=joshtriplett.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=joshtriplett.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=joshtriplett.org header.i=@joshtriplett.org header.a=rsa-sha256 header.s=fm1 header.b=H63ac0N8;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Vi8sSfpX
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfout.stl.internal (Postfix) with ESMTP id 2FF4A1D000F5
	for <linux-ide@vger.kernel.org>; Sun,  6 Dec 2026 14:27:47 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-10.internal (MEProxy); Sun, 06 Dec 2026 14:27:47 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	joshtriplett.org; h=cc:content-type:content-type:date:date:from
	:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to; s=fm1; t=1796585266; x=1796671666; bh=mIP/CwoBV7
	7VM2Op1OQaWX53iKZkwmKi050TGcSEF/s=; b=H63ac0N8nHtZRk7QkL02ugacR/
	bwWhuHCyIaorENQBfFe9mJZS5jZ1k5ZhNXyBKEUH/un/3+9O22K5NcKEZhsX3KIJ
	drXlpy8mNPRfgdILGg/ROy9UrBRnbLZJa+t0pzpGoMnMB4qvO/azHt7HIf/as+Ni
	3wkycfQ5zymhThiB9ucpNO/2SEC7oKk/nRLpNNSOhNvPygBSA35xZOL9nAwbfhVE
	uESVbc+1Jw6YpUgf1Wg4siad7UbBbtwM90SmXt4x2Rrtzo8uW58wz8Qs9VEuY+wV
	Q03HMGj70wuc+T0XEG/0iAduyoC04Z6CyRBZ3IOaUyR3kshfJFqQHMm3yBgA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:message-id
	:mime-version:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796585266; x=
	1796671666; bh=mIP/CwoBV77VM2Op1OQaWX53iKZkwmKi050TGcSEF/s=; b=V
	i8sSfpXIdwiKwg8N6XC5AmYMMzauypNrnjgBhaVBi6M+NH6UYd3+c+1Gl/PQGx1g
	aW0ELCvA6yvQcK5uwlGvZ0vhyYPDgVhEr51GAIVBFtU86QFjxiR0Z1ASVBGPGVAf
	WG3qa6hgb3x96hAgfVm9XkJBZYx898vsjDCw6D06T52CDSy2MwTBd8/qvYF4edlN
	PGIlOM6q2ZyMvMZ+spwRnDwqfNCTVc3Z3ymDjXvkHPj9Xyrgw5CI/pWDiLTukjUI
	LscSagpUBtPh1R3RGzGoVPnu6q5px8bZeee7NbE0G+zfZz434MZIIoEXIMHzyHMR
	H/pa5BE5M6v4KM7udG0cw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=joshtriplett.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796585266; d=joshtriplett.org;
	mf=PGpvc2hAam9zaHRyaXBsZXR0Lm9yZz4=;
	rt=PGxpbnV4LWlkZUB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:H1mcLqqlIk7s01G7gzgOLYc0qQcFK1kgIiGv+FCm8mDsENJ
	zSH4Q7gLApBIEzhDzks7BdHlZXhAO8m8Yz9Rd8Kb1pp6yq0TDodJrdWOWWiNDKxe
	k5XD/FKSquwSbBfimOS0JQFMHAPVDE0FRlYFVKxRPQ5zaANrTt9naioKmtrPxT1u
	eJvFu9bmeM269QrU2K97HlIcue8bhvmiv5U8VkwvpA03sUx3M3pyt+HgLPRlwryw
	u+BmnagTqyLF3MXMhsYQk7EYvIxS9oGcvtSalR0zzTzpTqN9wwMAzdtykEEbJprL
	0USDfTRdlu9x4dDZSqj+GQmG1xjw9xeYctsXzzA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=content-disposition,content-type,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:LEzs1e4AW0lAF2Hz/O8naCuZQQMZhmMLmx2FMIahj8Y=:KSa328kXGPRPjFnt7Yn5/DhbxfpNlogYI59KsnhnjDM=;
X-ME-Sender: <xms:MrcVa3VhBETy2cJ0-zCF6DukQob1cs85KWolURKvODu47yvR0p8MCQ>
    <xme:MrcVaxHH6bhwpVyefhw5z5XKz-NKUL8M9xFsCIghd9Na4jfWvWuVMdQPYKu2dNcU6
    IlehLDAAezq2n6mmkvD8HQ5C_ZbXrWlkeXNmta8HWZWR0j0S21seu0_>
X-ME-Received: <xmr:MrcVazfFJDurjSbxr6XnFdIlO2yYHOKQm12BopydzVG6E-agh9AMXuuJ3g>
X-ME-Proxy-Cause: dmFkZTFxCoqDpNJvtcSMElEA91SPsG3JvagayK828aMnNQ3DIC6N7OPqZpMqFdD/0brAA9
    q+4s6JyixZnEe36H9AafA5yvycKVi4kuW7Yye2xLgSSWuhk/OUGvuw/J3XhL77mQ1BlAHG
    uDdNuY4S9ZSntTGG/i+OOCuXr7jgwh30qfg1mLAqEd1Pm1MoC0Bogn2IwZGGglsBGo9oJ7
    tx2uooAlMLEcpqOd8cJODGKhGdrqquSrzOlfUXKHaARMtglvrRa7XE8tpTsAv0uZJwjVVh
    o4sJwHVEvaqHtJ3wb5G3BMR1QxczDQav+8s4PlsYVLnDcPbG54WxkohQI12ZcKldsdPdj5
    zlR9zyFPoi/raaZNQcWPvtgTn1c53rm8WMkhKC482yXzOBC3K1vD4wJjy0Xmi02Q6+TdxR
    2+iplRvOGzqcCmoP+xfvfGkOYzjJA8U4Tz4IRIixduZp/+9BcR3xv/F4j0mT+gSjcurEw4
    1w+L0GBKV7XYkKorb9hP/EYbQkyRRrxfLCb2mifacXnRb37DSFl+uzokOMBE26tjkV8AT6
    KRbF2B+iWEzys1emjesaqYRioxXRxGGbKlOQarf409hkIo0DGtMGSoUeA/m+AlWE8SMyGj
    AQOl7Qhibwp5efZ6GnNC4UfAy6yIR0yAIpOfA/LlA2Q/NUlEVU6eaJwICX3Q
X-ME-Proxy: <xmx:MrcVayK8h7wrOXCReydi-R95IVjOBcRJbXzLoNr3ejJO-ZVZBc4KjQ>
    <xmx:MrcVa4HuYnoeq5Q1aswDYrCIHaWN6ugSKtPknRNaprc13OysMN-AUg>
    <xmx:MrcVa1C0xLK6_jDJXIsS98RPGSBL_qUpv_9qciNHLVomAl_V_pEQkA>
    <xmx:MrcVa78ARLrq-xoVlDTZUA1W7bngXN_UrJuSlGM5L-y3wt4aiyHPrA>
    <xmx:MrcVa5VCbeiehfTWDHlE9TBpgUbabg8LVRrtFzT8lNJMZxndn6Mk6djz>
Feedback-ID: i83e94755:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 6 Dec 2026 14:27:45 -0500 (EST)
Date: Sun, 6 Dec 2026 11:27:44 -0800
From: Josh Triplett <josh@joshtriplett.org>
To: Damien Le Moal <dlemoal@kernel.org>, Niklas Cassel <cassel@kernel.org>,
	Jean Delvare <jdelvare@suse.com>, linux-ide@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] dmi: dmi_get_date: Always use DMI_BIOS_DATE
Message-ID: <7a6590b335a729ff526503307cd14cbfb72a7b7b.1796585183.git.josh@joshtriplett.org>
X-Mailing-List: linux-ide@vger.kernel.org
List-Id: <linux-ide.vger.kernel.org>
List-Post: <mailto:linux-ide@vger.kernel.org>
List-Help: <mailto:linux-ide+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ide+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ide+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ide+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

`dmi_get_date` supports passing in a DMI field, but every caller in the
kernel uses exclusively DMI_BIOS_DATE. Rename it to `dmi_get_bios_date`
and drop the `field` argument.

Signed-off-by: Josh Triplett <josh@joshtriplett.org>
---
 drivers/ata/ahci.c          |  6 +++---
 drivers/firmware/dmi_scan.c | 11 +++++------
 include/linux/dmi.h         |  4 ++--
 3 files changed, 10 insertions(+), 11 deletions(-)

diff --git a/drivers/ata/ahci.c b/drivers/ata/ahci.c
index 839adb0afea6..0185bd0f3c43 100644
--- a/drivers/ata/ahci.c
+++ b/drivers/ata/ahci.c
@@ -2204,7 +2204,7 @@ static bool ahci_sb600_enable_64bit(struct pci_dev *pdev)
 	if (!match->driver_data)
 		goto enable_64bit;
 
-	dmi_get_date(DMI_BIOS_DATE, &year, &month, &date);
+	dmi_get_bios_date(&year, &month, &date);
 	snprintf(buf, sizeof(buf), "%04d%02d%02d", year, month, date);
 
 	if (strcmp(buf, match->driver_data) >= 0)
@@ -2334,7 +2334,7 @@ static bool ahci_broken_suspend(struct pci_dev *pdev)
 	if (!dmi || pdev->bus->number || pdev->devfn != PCI_DEVFN(0x1f, 2))
 		return false;
 
-	dmi_get_date(DMI_BIOS_DATE, &year, &month, &date);
+	dmi_get_bios_date(&year, &month, &date);
 	snprintf(buf, sizeof(buf), "%04d%02d%02d", year, month, date);
 
 	return strcmp(buf, dmi->driver_data) < 0;
@@ -2414,7 +2414,7 @@ static bool ahci_broken_lpm(struct pci_dev *pdev)
 	if (!dmi->driver_data)
 		return true;
 
-	dmi_get_date(DMI_BIOS_DATE, &year, &month, &date);
+	dmi_get_bios_date(&year, &month, &date);
 	snprintf(buf, sizeof(buf), "%04d%02d%02d", year, month, date);
 
 	return strcmp(buf, dmi->driver_data) < 0;
diff --git a/drivers/firmware/dmi_scan.c b/drivers/firmware/dmi_scan.c
index a3f7dabd4955..6671d18c9e65 100644
--- a/drivers/firmware/dmi_scan.c
+++ b/drivers/firmware/dmi_scan.c
@@ -1018,8 +1018,7 @@ const struct dmi_device *dmi_find_device(int type, const char *name,
 EXPORT_SYMBOL(dmi_find_device);
 
 /**
- *	dmi_get_date - parse a DMI date
- *	@field:	data index (see enum dmi_field)
+ *	dmi_get_bios_date - parse the DMI BIOS date
  *	@yearp: optional out parameter for the year
  *	@monthp: optional out parameter for the month
  *	@dayp: optional out parameter for the day
@@ -1035,14 +1034,14 @@ EXPORT_SYMBOL(dmi_find_device);
  *	On return, year, month and day are guaranteed to be in the
  *	range of [0,9999], [0,12] and [0,31] respectively.
  */
-bool dmi_get_date(int field, int *yearp, int *monthp, int *dayp)
+bool dmi_get_bios_date(int *yearp, int *monthp, int *dayp)
 {
 	int year = 0, month = 0, day = 0;
 	bool exists;
 	const char *s, *y;
 	char *e;
 
-	s = dmi_get_system_info(field);
+	s = dmi_get_system_info(DMI_BIOS_DATE);
 	exists = s;
 	if (!exists)
 		goto out;
@@ -1087,7 +1086,7 @@ bool dmi_get_date(int field, int *yearp, int *monthp, int *dayp)
 		*dayp = day;
 	return exists;
 }
-EXPORT_SYMBOL(dmi_get_date);
+EXPORT_SYMBOL(dmi_get_bios_date);
 
 /**
  *	dmi_get_bios_year - get a year out of DMI_BIOS_DATE field
@@ -1101,7 +1100,7 @@ int dmi_get_bios_year(void)
 	bool exists;
 	int year;
 
-	exists = dmi_get_date(DMI_BIOS_DATE, &year, NULL, NULL);
+	exists = dmi_get_bios_date(&year, NULL, NULL);
 	if (!exists)
 		return -ENODATA;
 
diff --git a/include/linux/dmi.h b/include/linux/dmi.h
index fbb62f7c3111..c98894f2e245 100644
--- a/include/linux/dmi.h
+++ b/include/linux/dmi.h
@@ -123,7 +123,7 @@ extern const char * dmi_get_system_info(int field);
 extern const struct dmi_device * dmi_find_device(int type, const char *name,
 	const struct dmi_device *from);
 extern void dmi_setup(void);
-extern bool dmi_get_date(int field, int *yearp, int *monthp, int *dayp);
+extern bool dmi_get_bios_date(int *yearp, int *monthp, int *dayp);
 extern int dmi_get_bios_year(void);
 extern int dmi_name_in_vendors(const char *str);
 extern int dmi_name_in_serial(const char *str);
@@ -144,7 +144,7 @@ static inline const char * dmi_get_system_info(int field) { return NULL; }
 static inline const struct dmi_device * dmi_find_device(int type, const char *name,
 	const struct dmi_device *from) { return NULL; }
 static inline void dmi_setup(void) { }
-static inline bool dmi_get_date(int field, int *yearp, int *monthp, int *dayp)
+static inline bool dmi_get_bios_date(int *yearp, int *monthp, int *dayp)
 {
 	if (yearp)
 		*yearp = 0;
-- 
2.55.0

