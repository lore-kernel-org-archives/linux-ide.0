Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796800653;
	b=0Zjs4ubUkX8xSr87eOG3AL5jznXa+bQ1H94OdclemPG5E6ISeNkI/ahDX7jxa9nXuiju
	 btrirdCe5WOeHsMGNytkNpzStuz+xUiE4rbPlyKgngjgNd6hrz/M6b89dOrH+GBbYQxFf
	 hFKR+0XKm7vRjw40c7sHFoIE9LG1CWXbe55ai5l9EajiNuqoakin3BR69XLq7OAStyneI
	 W/h6A5pLhPaX6oa89wUgx1/nek9UVsF/KfLlAeeyOv9uG/bjkhCcjZvXFj9OwKUiljpK/
	 WfA/BsqboIgRocmXWLUokRDwStuTIRkbC5pyItl0rKyWnZjP+V2sW9ybfjQoWvlqUhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796800653;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=XUhff+pbyVIkT3RGaC3cfETUK4e9J94ebxPgR2J3b6A=;
	b=nVBR6VfIJE6H2C2jt7+uDnVLi9kSw+gUFxBhZMkG5EmVAs6QFzYWganO/LBh0CeITPjx
	 k9zZz5t/Oha6SuBwPuQgiB7i8Wn8kJS9yGjt0opxkciRw3OGiUMJa6jEHkCPS6B5lan8X
	 7c8LQgRURr3696GslknYG73YuQSr/LsU87oVjTLqLOJrLb2+FGcmR5sV1rVRJd1q8vVb3
	 j8CCrT7r7lH1pLWIoCD08ya4NtLNV2F84UyP8vLXanv4MmfWmxgG7POlPZCsaYpfVHLAT
	 7S8Dk0zLJz3eWxJxk/ei8xrUxNvpiWraBDQDigPTEZghip41V4qzn09YXQwa7lTEYNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C77MfMGC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24B1E606A31D
	for <linux-ide@vger.kernel.org>; Wed,  9 Dec 2026 07:17:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C77MfMGC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1FE9B1F0092B;
	Wed,  9 Dec 2026 07:17:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796800652;
	bh=XUhff+pbyVIkT3RGaC3cfETUK4e9J94ebxPgR2J3b6A=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=C77MfMGCp96+1DOxkgHMS4oZA+sF0frIDVgvTSkFEn4arDgEET9EI2DSPMXIi/X9j
	 SkMwtp0sozFwpnW2uZR16c6ykQVWcnn6oqFKMKJUKhSX97hK3W/cVX4xyx/omIgRAP
	 ICzkMWIbi7v4I7C7QMeBLRHYPAOfMQinPocTjgST4Eaw22PFn5Z+lo2a87K9H9uyXA
	 7VGRylPrIr8o43Dw9j4mbse2g11BU/FJBaBw3Z12TKAjnAFCp26BfYiB13UDK76l+I
	 BBauRBxNLBRGUDYu9a/CnF2U8p+bjR6DINchG+Ot7bqYVZZG63Cq5hKKVUyl/NIOZY
	 uBQTheDVCZF1w==
Message-ID: <92cd0a8f-74e4-4926-a700-c4ad23b25cdd@kernel.org>
Date: Wed, 9 Dec 2026 16:17:30 +0900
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
Subject: Re: [PATCH] ata: use memcpy_and_pad() where appropriate
To: Dmitry Antipov <dmantipov@yandex.ru>, Niklas Cassel <cassel@kernel.org>
Cc: linux-ide@vger.kernel.org
References: <20261209063805.521262-1-dmantipov@yandex.ru>
From: Damien Le Moal <dlemoal@kernel.org>
Content-Language: en-US
Organization: Western Digital Research
In-Reply-To: <20261209063805.521262-1-dmantipov@yandex.ru>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/9/26 15:38, Dmitry Antipov wrote:
> Prefer memcpy_and_pad() over memset()/memcpy() to simplify
> acard_ahci_qc_prep(), ahci_qc_prep(), atapi_xlat(),
> sata_fsl_qc_prep() and sil24_qc_prep().
> 
> Signed-off-by: Dmitry Antipov <dmantipov@yandex.ru>

Looks good.

Reviewed-by: Damien Le Moal <dlemoal@kernel.org>

-- 
Damien Le Moal
Western Digital Research
