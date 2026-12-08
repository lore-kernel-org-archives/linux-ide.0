Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796730433;
	b=v2xXArmG/GhCnJYDQ4vWjq2A38geciVVnHssAjZSEZDxLfV28xLwLSFAnWtV7fBauaiN
	 6ag4iWXoCZZ6iJqx+fjyJe9dcFtz8/oUYYjriI0gIF4e56vOuhMPEsayQNN490j2OGfwK
	 L9/jmukUquOqrjnmNDHagqWwabG10M1udCIN4v7yhWS/SnaZ2vLjlHPjS7nkPDTACudHz
	 Ywkj+u/inUf3j3jzR2U87dlJO5bT2qtgg7w4U4e5M0E63OGu54IoB4qML7W0Edr64cZwD
	 ZBDfJTqwZszXHMDmYMG55mdNPiCR0uYg2lJO/HTmqZPBBAxI/xThYjonl48heR8zH4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796730433;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iNhiX3xFNUfD9h625rMh4yX0Ne6vm3t6QKAvKXh3Kz0=;
	b=GEPBW7TaqzouYO9eRd1TT23+gVIm1fPlaJzYYtkODwPC7d3ouSZgKN9ahY57p+IO5UlI
	 8Zr4vST62UadWrn2I3LTDIv1K6MirVNU/vMpp8OwvmAvB2prS3pnQ9hYd//fG5XHN1ed7
	 JekOe4XZH1TokYrrtnNTit0n8JOGaNagwzLqbMhtYH0zwaN1RKNi+x54jaguia04Jt7Jc
	 G/Vi5+cFFtvesHCT/6b+1R3UdtNGlaEpTcBQ1ftjbFSSyoIjgnPqpx6zochDVNu4ISwRB
	 +qlasgcfuR3JO6MxfycYs84dGeTbx+pKU2wdrTv5R1prlDSKw/7LHhD33gzS0ckkgKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G623u4pH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33021606A31D
	for <linux-ide@vger.kernel.org>; Tue,  8 Dec 2026 11:47:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=G623u4pH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F4D11F0092B;
	Tue,  8 Dec 2026 11:47:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796730432;
	bh=iNhiX3xFNUfD9h625rMh4yX0Ne6vm3t6QKAvKXh3Kz0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=G623u4pHoD6q0egFq4EF10kS8qDmrCMdIX3Cp2hnhU2RVmOygueUVEE5FRdkBYeyn
	 53F8ZcCD2NyYeFblHJxtndZ10q2Q+vRu9OVnMNzS9bXCnm7NvmZXmCzTcYA7evkTmo
	 jh8ftWM93gL33VQgYJZzyehbXPvnlnWgk8+LpdW8h2kobHj2zP3ee52U8u+qnxNpVE
	 Q21Scmt4iC737F+Tbts/qOJO5Zb/ozhI+58NpJt2krEUDkS+prgyrOxjYMgpZNLaZd
	 MqXaMQ/ugsy65HWVzd43/LO2vxiTL0XN1Iepyshz24FQP2F05iHonSqlLLOa08Xl3o
	 RHi+Nqj9qMsXA==
Message-ID: <sashiko-outbox-256317@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATHCH] iommu/vt-d: Disable superpages on Haswell when
 integrated graphics is enabled
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tobias Laas" <tobias.laas@posteo.de>, linux-ide@vger.kernel.org
Cc: dlemoal@kernel.org, cassel@kernel.org
In-Reply-To: <5AF52F95-D2CC-4D90-85FD-5EAA3096ADEA@posteo.de>
References: <5AF52F95-D2CC-4D90-85FD-5EAA3096ADEA@posteo.de>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-ide@vger.kernel.org
List-Id: <linux-ide.vger.kernel.org>
List-Post: <mailto:linux-ide@vger.kernel.org>
List-Help: <mailto:linux-ide+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ide+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ide+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ide+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 11:47:12 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] iommu/vt-d: duplicate 60 Haswell PCI IDs in .pci_fixup_header
  table
- [Low] iommu/vt-d: contradictory DMAR unit count in commit message
--

commit 87d11d0a21fd5f81685ad3d3d8763b7b98569283
Author: Tobias Laas <tobias.laas@posteo.de>

iommu/vt-d: Disable superpages on Haswell when integrated graphics is enabl=
ed

This commit adds a PCI header quirk for Haswell integrated graphics devices
to disable Intel IOMMU superpages early during boot.

Link: https://askubuntu.com/q/1565093
Link: https://bugzilla.kernel.org/show_bug.cgi?id=3D220693
Link: https://bugzilla.kernel.org/show_bug.cgi?id=3D221545
Link: https://bugs.debian.org/1112627
Link: https://github.com/omacom/omarchy/issues/12550

> Before v6.13-rc1, the superpage level used was the smallest common
> denominator across all DMAR units. Since the Haswell graphics DMAR unit
> reports SLLPS =3D 0, superpages were not used when the integrated graphics
> was enabled. In this case, the BIOS only exposes one DMAR unit.

[Severity: Low]
Is the last sentence backwards?  When integrated graphics is enabled, the
BIOS exposes two DMAR units (dmar0 with SLLPS =3D 0 and dmar1); it only
exposes one DMAR unit when integrated graphics is disabled.

> diff --git a/drivers/iommu/intel/iommu.c b/drivers/iommu/intel/iommu.c
> index 1a44c438603c3..badb760af1d03 100644
> --- a/drivers/iommu/intel/iommu.c
> +++ b/drivers/iommu/intel/iommu.c
> @@ -4153,6 +4153,76 @@ DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x2e=
30, quirk_iommu_rwbf);
>  DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x2e40, quirk_iommu_rwbf);
>  DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x2e90, quirk_iommu_rwbf);
> =20
> +static void quirk_iommu_no_superpage(struct pci_dev *dev)
> +{
> +	if (risky_device(dev))
> +		return;
> +	pci_info(dev, "Disabling IOMMU superpages\n");
> +	intel_iommu_superpage =3D 0;
> +}
> +
> +/* Haswell requires superpages to be disabled when integrated graphics i=
s enabled */
> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0A02, quirk_iommu_no_sup=
erpage); /* ULT GT1 desktop */
> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0A06, quirk_iommu_no_sup=
erpage); /* ULT GT1 mobile */
> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0A0A, quirk_iommu_no_sup=
erpage); /* ULT GT1 server */

[ ... ]

> +DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x0D2E, quirk_iommu_no_sup=
erpage); /* CRW GT3 reserved */

[Severity: Low]
Can this reuse INTEL_HSW_IDS from include/drm/intel/pciids.h instead of
adding 60 separate DECLARE_PCI_FIXUP_HEADER entries?

Each DECLARE_PCI_FIXUP_HEADER emits a permanent entry into
.pci_fixup_header (and a global stub function under CONFIG_LTO_CLANG),
which pci_do_fixups() scans linearly for every enumerated PCI device.

include/drm/intel/pciids.h has no DRM dependency (as in
arch/x86/kernel/early-quirks.c).  A single DECLARE_PCI_FIXUP_CLASS_HEADER
for PCI_BASE_CLASS_DISPLAY matching a table built with INTEL_HSW_IDS
avoids duplicating the IDs and adds only one .pci_fixup_header entry.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/5AF52F95-D2CC-4D90-=
85FD-5EAA3096ADEA@posteo.de?part=3D1
