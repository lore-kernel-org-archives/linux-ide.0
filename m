Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251646;
	b=JV4oZH5vG3VqGDPX98VLRsxda3liDTH2EVIhtNhqD5VZSzkcVP7BK7p20n9ECy3j2lj+
	 qcAK3YJsMs2LabMvNJAL5gsuj+vSLApRWmcNrOl+1P9IKZDy9GgPwfb46tvNcWPqsM0CW
	 ssbOamGT1eRwejBWzviszplNC46NExKYA/ThTlFnx1rdC52srhBcESJmPwPcFHapxfjY3
	 zakL9WhRWr1x/zHd6RrgxqPk6gOOuCY/PC1F/hZVT7de8mnJ2xZLle3BapqioISHGaxeB
	 5WYgSYDTTK6J42ChfKr8/VbZkvqmm/WEdjQy3rZIjN31+KBrJhcXl4KvEi0+2jwB6Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251646;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=crt3UaYoMBW7dz0+JOjBNy8ucFwDeTtHAKcSusxYmQc=;
	b=ocIHsDMkZfefhar5vKGV16coAYriXmSAe1sRNYnaW04SRpgACLGxXsqBoU2qF1Gs2KqK
	 gYgIQPHV0mewmoVEGFZiV9TLYl2Xvm+KQ7U2L1ryw+ezVRhw66iO5HVmyd3EgjJvwXxBL
	 1hOTk5CDVRVArMXDMZtMgx+7rLzTCnmINRY2faRx4VyYP1RV1qL9SH98X0GutFpee+oEo
	 F0KvZc5/hHxO/BvvqyJVAxpun/n1NEg2xwgLRA0+tYjXt69I643G6xSz6Jha8kzHd7qYH
	 a1uEsvnVg1Ymom3INjTCci1nDnJPspyBLWFA72TDa+CFdoSLntyOtk8iuMT51GLN5GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZO7zDCEY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9A81606A31D;
	Mon, 14 Dec 2026 12:34:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZO7zDCEY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 755661F01563;
	Mon, 14 Dec 2026 12:34:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797251646;
	bh=crt3UaYoMBW7dz0+JOjBNy8ucFwDeTtHAKcSusxYmQc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=ZO7zDCEYD5OUGMn5ZBxmBgLH4Lvqd6RUNR+Pj7C/COD3KVEIhK/azptUtH8/FGX+v
	 yhOjEGZ25yvt20Wo302zyCqAKMilFAaALhWv++GRKmot2GujFwpQHVxkIWYWnffShZ
	 lYjV1NyhYC3n93hAmPs7jfe4EgSIkycThjO1oo0tCFuqrAjgauw8E6WmiQQWhzYEZu
	 qXCNmQXBU8wsxhs8qB6P4xZ3Xo7gxT+DnsynyHRj7liR7IbMS8qkuzi/7A3NRsnPC7
	 mh6d1jwyOuWWm5H5jQegl7/iulhe6Xa5HgWliWrqx0Er+P+ezGIq5Bjz3FVUALr3L5
	 Tz86P4buxESyA==
Message-ID: <19858953-89c0-4212-a3af-e75d20e00bd0@kernel.org>
Date: Mon, 14 Dec 2026 21:34:03 +0900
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
Subject: Re: [PATCH] ata: libata-transport: avoid 32-bit overflow in
 ata_show_ering()
To: Jingyi Sun <1045704958@qq.com>, Niklas Cassel <cassel@kernel.org>
Cc: linux-ide@vger.kernel.org, linux-kernel@vger.kernel.org,
 stable@vger.kernel.org
References: <tencent_D8D371F7755DB58A56A17CF877349216E407@qq.com>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <tencent_D8D371F7755DB58A56A17CF877349216E407@qq.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/14/26 19:14, Jingyi Sun wrote:
> In ata_show_ering(), rem is a u32 remainder in [0, HZ - 1] and
> NSEC_PER_SEC is 1000000000L. On 32-bit architectures where long is
> 32 bits, rem * NSEC_PER_SEC overflows 32-bit arithmetic for every
> rem >= 5 (95% of timestamps at HZ=100, 98% at HZ=250, and 99.5% at
> HZ=1000) before dividing by HZ.
> 
> For example, at HZ=100 with rem=50 (0.500000000 s), the wrapped value
> prints 027553597 instead of 500000000.
> 
> Widen rem to u64 and use div_u64() so the sub-second nanosecond field
> is computed accurately on 32-bit architectures.
> 
> Fixes: f3f99d37e668 ("ata: fix "ering" sysfs time printing")
> Cc: stable@vger.kernel.org
> Signed-off-by: Jingyi Sun <1045704958@qq.com>
> ---
>  drivers/ata/libata-transport.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/ata/libata-transport.c b/drivers/ata/libata-transport.c
> index 95862dc34419..a9fae8465201 100644
> --- a/drivers/ata/libata-transport.c
> +++ b/drivers/ata/libata-transport.c
> @@ -394,7 +394,8 @@ static int ata_show_ering(struct ata_ering_entry *ent, void *void_arg)
>  	seconds = div_u64_rem(ent->timestamp, HZ, &rem);
>  	arg->written += sprintf(arg->buf + arg->written,
>  				"[%5llu.%09lu]", seconds,
> -				rem * NSEC_PER_SEC / HZ);
> +				(unsigned long)div_u64((u64)rem * NSEC_PER_SEC,
> +						       HZ));

Please change the format to "[%5llu.%09llu]" and remove the cast to unsigned long.

>  	arg->written += get_ata_err_names(ent->err_mask,
>  					  arg->buf + arg->written);
>  	return 0;


-- 
Damien Le Moal
Western Digital Research
