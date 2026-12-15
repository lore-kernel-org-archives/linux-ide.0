Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797312269;
	b=pWcMVDH4kwr2FU3CVH0y/qP+97io+0FqLNJ+GYU0xk5l1aHtNnzneVcSpIcuC+JZfQ2T
	 IVIBHOrqCTOsQebv2txHOtJZ82Sdh1jOt503HInNnyCwhs+V7MUmMH0mSON+jm45IaC8F
	 /yfoBJ8stYRH7230qvOFKatQ0ytRsfreNemqn7VI8SeHM34+z7W+Tkstn7FHP0vQ6IXxs
	 b10Y8rC6fu7x2TBAsmyh5CtM87cOfh8jjE5+Y3+GTwDo/JlQ/seWz+I0OEX81//5wQKNn
	 3SVPXzBRs6yimshXwpabsOU0poNu+T5+Og2shE06aQuRLdpoF9hXkcq+g3UX8Oa8E3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797312269;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=s/zNaT8Vl5MY+4R/YLNIe7B+fQ1PtVSwIimiOeCBYac=;
	b=o5I5d8jRGVugguSA5yM9RoarqOm0Avph1gz/4iveLyd6PSYjYvo2hsFd5RdcUDR5G1mz
	 P9WZu9PLe6QR7MmAjlqxqXEF7NwLh9wYv8eNDk7fko5cJAVSBDwEPuOBAizeQ03UZ1533
	 VfzytnkYQ4DYquGYckdWBinNoYV0mC3m95bgsTvOyN6UrywPYMh867QrziUk14rK6aSsC
	 gZLH/qzYTSesqMbOWH3MnZ7UXqKKp/BaepHDX8mmeyHnOHbrjMcCtAco/cpH6DBA1ENjz
	 emhYbvJNhDFkRLwLXGUr/C9FrtT4AzTop4zwgkLUhHtIB0IJE9ut58BgI6RUpvYdQ8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j8l+TniP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAA16606A31D
	for <linux-ide@vger.kernel.org>; Tue, 15 Dec 2026 05:24:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j8l+TniP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5A2C1F01564;
	Tue, 15 Dec 2026 05:24:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797312269;
	bh=s/zNaT8Vl5MY+4R/YLNIe7B+fQ1PtVSwIimiOeCBYac=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=j8l+TniPSagoS2cSPMto7NwvnkrryB3uW04dq3Fe+s0fo2U/4w5YTgk6kILRCoAu0
	 cyKwXjlhXNrg/iGjuST27oqrJzak6UObAcv7IfWZPfnyEpmOFWx5bX5okR53Rhh4ZX
	 QEUwOgwmb5fB3BkH74KEWKMnG9gJdRSGA9/IIbC2AsNwrG1YUHknEojjklCfzmiA5c
	 3WZLjVhxUYCns6vkbbN37q8Doafl+0draqn6NP3jq4BYGgV065Davw4OvHxRndmOni
	 /vvRtDPmmye5wo08Q8LBbgMjIxLmQeap5D79oR4iKyUmQzC4c2RO2HoWlryIcRYja4
	 M2OZfkAtvljaw==
Message-ID: <7a112ee1-89c1-47a0-be32-47ccd02f19f6@kernel.org>
Date: Tue, 15 Dec 2026 14:24:27 +0900
X-Mailing-List: linux-ide@vger.kernel.org
List-Id: <linux-ide.vger.kernel.org>
List-Post: <mailto:linux-ide@vger.kernel.org>
List-Help: <mailto:linux-ide+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ide+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ide+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ide+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] ata: pata_sis: read the LPC bridge revision before
 pci_dev_put()
To: Yuho Choi <oss.patchbox@gmail.com>, Niklas Cassel <cassel@kernel.org>
Cc: linux-ide@vger.kernel.org
References: <20261215013828.2422064-2-oss.patchbox@gmail.com>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <20261215013828.2422064-2-oss.patchbox@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/15/26 10:38, Yuho Choi wrote:
> sis_init_one() gets the LPC bridge with pci_get_slot(), drops the
> reference with pci_dev_put() and then reads lpc_bridge->revision, when
> the bridge may already be freed.
> 
> Read the revision before dropping the reference, as pata_sl82c105 does
> since commit 7700a31039cd ("ata: pata_sl82c105: fix bridge revision
> use-after-free").
> 
> Fixes: 44c10138fd4b ("PCI: Change all drivers to use pci_device->revision")
> Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>

Applied to for-7.5. Thanks!

-- 
Damien Le Moal
Western Digital Research
