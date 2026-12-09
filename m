Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819674;
	b=LB+oOCnYFRd6SlMoJZLqY0TlDV/ae82C9+aEWhEla+2ikfA/a+ie7FJM9CHRFgrCmU7F
	 ZJJ7xp7cpoQ3ZdWpS4q2KzHKK/dZaC7Lzwrnkqc23BTd091L2kZLusDBzjqTD9F40n30e
	 TgPkNQXT6Md3HObyPR0re++fxvhl17/2vxqdcfzvME3v0z9CByE/5+Y/IPoUw1T5yGYj9
	 MZWc8N2lolEelKVO1iYz65rzD+wCdprcUZH8GttfFpj6aXiTlZBpGziRVTZkeSAAKnWqp
	 tBJAbzD47D4UgPTU3oSoYmPgoWqMWXTSRJrq59QaKDgJK4O/rS2XPOND9iEZdtqJ9lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819674;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=shj4cS+j/qgj9YOCw/+TUV12JFqwIStl3wmy0poXm/E=;
	b=fS5S7VCXZAqXiT3erK/c70S9rQmP56j5iIGkza21TC1U/X+RcKP30rFt7sNB+U2wmxwG
	 ybKETm/CmMykebdHAailgR+j+g0eWyOP8+ZaS3tq6imI46Lg0K8+9sYUfYyQTDARxGmUi
	 oQnTnDY4yCEwdhWsBxWIw8RfP9Qlm6jKydKS9jbUVGjit5gjEFvR0Vopdmh2a0D3swzqI
	 VcGA9qaBGADDSuFEmRt/vaJGuThRYDt1qaSA01ZkrmIm7LK3A3yUUjTXACirVNQ9RAqJ0
	 tr3+lQbWT4KAcVBZuat5BE1J9SijsJDZhVv+GCS8plOvh5P6V+7sAU5tQxZ1llLDUmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NHeaTMYk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D68A606A31D
	for <linux-ide@vger.kernel.org>; Wed,  9 Dec 2026 12:34:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NHeaTMYk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D506E1F0092B;
	Wed,  9 Dec 2026 12:34:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796819674;
	bh=shj4cS+j/qgj9YOCw/+TUV12JFqwIStl3wmy0poXm/E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NHeaTMYk1mUMwvk3sdvr8HiHvRIB/Md2mMoh41HLWIyG2APbhIJpcwzvcuZ6+SIPO
	 tmeEMBkiOY4WnNp9zcAOxy4B9EcsVj95ABOiKZHlMwT3o/7GJEJhOAr8ZbBQIXvL0O
	 KAEgGg8FRTB4qTYNiUMM7szgPc9k3hRfHG45GcJo2ymfGq8mKN7LUemQoXCzTpLgWz
	 gT5tZ+HteABIxqdeqP6n61bKLUwm0BqxQdccAy7Rjysn6bJJ6byAlxmN5y4hFUxrB3
	 m39Kbyxhhi7kSK4qiaNsfAMTFk+DOOmpiqqjfVMMkOjeIN9QdRfHizvzsNBatUgAf4
	 OInYdj9dmYQaQ==
Message-ID: <sashiko-outbox-258739@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2] iommu/vt-d: Disable superpages on Haswell when
 integrated graphics is enabled
Reply-To: sashiko-reviews@lists.linux.dev
To: "Tobias Laas" <tobias.laas@posteo.de>, linux-ide@vger.kernel.org
Cc: dlemoal@kernel.org, cassel@kernel.org
In-Reply-To: <E4121B91-F16A-4673-9017-1981FA49ABEC@posteo.de>
References: <5AF52F95-D2CC-4D90-85FD-5EAA3096ADEA@posteo.de>
 <sashiko-outbox-256317@kernel.org>
 <E4121B91-F16A-4673-9017-1981FA49ABEC@posteo.de>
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
Date: Wed, 09 Dec 2026 12:34:33 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] iommu/vt-d: quirk_iommu_no_superpage() calls risky_device()
  before ID match
--

commit 479d7beb11f524513e10459aac380482b52adbb4
Author: Tobias Laas <tobias.laas@posteo.de>

iommu/vt-d: Disable superpages on Haswell when integrated graphics is enabl=
ed

This commit adds a PCI header fixup that disables Intel IOMMU superpages
when a Haswell integrated graphics device is detected.

Link: https://askubuntu.com/q/1565093
Link: https://bugzilla.kernel.org/show_bug.cgi?id=3D220693
Link: https://bugzilla.kernel.org/show_bug.cgi?id=3D221545
Link: https://bugs.debian.org/1112627
Link: https://github.com/omacom/omarchy/issues/12550

> diff --git a/drivers/iommu/intel/iommu.c b/drivers/iommu/intel/iommu.c
> index 1a44c438603c3..66ba9a055329b 100644
> --- a/drivers/iommu/intel/iommu.c
> +++ b/drivers/iommu/intel/iommu.c

[ ... ]

> @@ -4153,6 +4154,33 @@ DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x2e=
30, quirk_iommu_rwbf);
>  DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x2e40, quirk_iommu_rwbf);
>  DECLARE_PCI_FIXUP_HEADER(PCI_VENDOR_ID_INTEL, 0x2e90, quirk_iommu_rwbf);
> =20
> +#define INTEL_DEV_ID(_id, ...) (_id)
> +static const unsigned short intel_haswell_igfx_dev_ids[] =3D {
> +	INTEL_HSW_IDS(INTEL_DEV_ID)
> +};
> +
> +static void quirk_iommu_no_superpage(struct pci_dev *dev)
> +{
> +	int i;
> +
> +	if (risky_device(dev))
> +		return;
> +	/*
> +	 * Haswell requires superpages to be disabled when integrated
> +	 * graphics is enabled
> +	 */
> +	for (i =3D 0; i < ARRAY_SIZE(intel_haswell_igfx_dev_ids); i++) {
> +		if (dev->device =3D=3D intel_haswell_igfx_dev_ids[i]) {
> +			pci_info(dev, "Disabling IOMMU superpages\n");
> +			intel_iommu_superpage =3D 0;
> +			break;
> +		}
> +	}
> +}
> +
> +DECLARE_PCI_FIXUP_CLASS_HEADER(PCI_VENDOR_ID_INTEL,
> +	PCI_ANY_ID, PCI_BASE_CLASS_DISPLAY, 16, quirk_iommu_no_superpage);

[Severity: Low]
Can calling risky_device() before matching intel_haswell_igfx_dev_ids[]
emit spurious warnings for unrelated Intel display devices?

Since the fixup matches PCI_ANY_ID, any non-Haswell Intel display device
on an external PCIe or Thunderbolt link has dev->untrusted set, causing
risky_device() to log warnings about a skipped IOMMU quirk and advise
contacting the BIOS/platform vendor even though the quirk does not apply.

Moving the risky_device() check inside the matching branch, as
quirk_igfx_skip_te_disable() does, avoids these warnings while still
guarding against untrusted devices spoofing Haswell IDs.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/E4121B91-F16A-4673-=
9017-1981FA49ABEC@posteo.de?part=3D1
