Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797230499;
	b=sWxuEM/qNUGRe2EQ3zzRefurj2DdeSxUhv2MGWneafxVTbgw/YiygHZTiGqlPbGYX2t1
	 W6znv5OPr+wE86rhZxBuijnygAwTiTs0ZA49ztcqsoTUjMnWTpG57qyI+h9EsPAeuqVjR
	 pzgf8vEwRr+keXJSl0f0u2njAGYs7vUoqrQSCQlZGhhq9INs6ONfako8eh4zMdyZ4pweu
	 h77Jq/lei/JfrBvTA+AEvK6Y96zELVjYIakTn531hO2goE+KX1sSbvSSakwDSxbj3HKsd
	 jy1vYo2zBAD2DMyWkD+P5OwQKfd258QKPHZgowhB+cxYoXIMdtpg7VNhIC2hCaekwCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230499;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=fYHPepvYbBhCsTpct8nIWEvrQHIj2lY1UckgwUMh9J4=;
	b=E3pl9nlLDVvS48TcyEYpGC5EXNpngBQljH4WkDpf0a7mj086rSDypiDmxbYUO0Zggiia
	 huRVtCHH2E9pxwlOBHRncvMdbVfpPFrejuxQRwlsL0KcoR9/fq5YNiYIe0McFCJl4oJoI
	 Iof9LlebgVNPsrjafeQHhsXQ/HveatKr9EhseljYqfSxUw/1ascwvzauurhUzBIE/m/F7
	 0cEffr3FQN1hgOq/OlmOw7RFYuJc6ys1vxUit57uP21kpOaPVTVLRLkpS1GFEgsrwpMNU
	 2GG42zzXWEsSOSa6BtGMZZ6OexFY65AT6sxMxSshGFkAKqwVENLZJcwhAzqUk+2QYxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jVcdRpYR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC2F3606A31D;
	Mon, 14 Dec 2026 06:41:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jVcdRpYR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E7C721F00936;
	Mon, 14 Dec 2026 06:41:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797230499;
	bh=fYHPepvYbBhCsTpct8nIWEvrQHIj2lY1UckgwUMh9J4=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=jVcdRpYRrBVZ0DA7Kn3bxJK1FHbxddIXaeUC7F1uIwGdbDyKFlfHteX/wfeQefxZA
	 NtuXVBHY4r3GnsU84QU+xZrPRepOP7vYNSLGpmrYgxiu89rmUExO1SqEtBB0OHFFDn
	 y4FMxAuty8+hLwkc2GjfBSQo0gOf8fzY74arOt1LkV/nGkhHlH619KgAnC3iGTgaSG
	 CcLE7XDh+Ps9fOXp0ZE6ZibEWgn2xNuDOGQs1/J8pz+pYCrmwi2QGy5JvduvksDn7/
	 MFrDAZw9EARhqnUli5PKwK5lLKqllAvbfghyAGpx3RU7RtY7kOmXhD2DwhH9AnbLfq
	 pN/zOGjhiNNBw==
Message-ID: <7afaf543-38fe-4bd3-8a2c-83b0f3781f28@kernel.org>
Date: Mon, 14 Dec 2026 15:41:37 +0900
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
Subject: Re: [PATCH V2] MAINTAINERS: Drop entry for pata_arasan_cf
To: Viresh Kumar <viresh.kumar@linaro.org>, Niklas Cassel <cassel@kernel.org>
Cc: linux-ide@vger.kernel.org, linux-kernel@vger.kernel.org
References: <31c43a37e5ad6a9cc0544c4c60c2d478a883d363.1797223386.git.viresh.kumar@linaro.org>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <31c43a37e5ad6a9cc0544c4c60c2d478a883d363.1797223386.git.viresh.kumar@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/14/26 13:43, Viresh Kumar wrote:
> I no longer have access to the hardware or time to maintain this
> driver. Drop the entry for pata_arasan_cf.
> 
> Signed-off-by: Viresh Kumar <viresh.kumar@linaro.org>
> ---
> V2: Drop the entry itself and add .h to libata.
> 
>  MAINTAINERS | 8 +-------
>  1 file changed, 1 insertion(+), 7 deletions(-)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 93abbb315065..6ac0e8c9b935 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -15215,13 +15215,6 @@ Q:	http://patchwork.linuxtv.org/project/linux-media/list/
>  T:	git git://linuxtv.org/mkrufky/tuners.git
>  F:	drivers/media/dvb-frontends/lgdt3305.*
>  
> -LIBATA PATA ARASAN COMPACT FLASH CONTROLLER
> -M:	Viresh Kumar <vireshk@kernel.org>
> -L:	linux-ide@vger.kernel.org
> -S:	Maintained
> -F:	drivers/ata/pata_arasan_cf.c
> -F:	include/linux/pata_arasan_cf_data.h
> -
>  LIBATA PATA FARADAY FTIDE010 AND GEMINI SATA BRIDGE DRIVERS
>  M:	Linus Walleij <linusw@kernel.org>
>  L:	linux-ide@vger.kernel.org
> @@ -15255,6 +15248,7 @@ F:	Documentation/devicetree/bindings/ata/
>  F:	drivers/ata/
>  F:	include/linux/ata.h
>  F:	include/linux/libata.h
> +F:	include/linux/pata_arasan_cf_data.h

Actually, looking at the code, this file is completely useless under
include/linux and can be integrated directly in drivers/ata/pata_arasan_cf.c. So
I will add another patch to do that and tweak this commit accordingly. No need
to resend.


-- 
Damien Le Moal
Western Digital Research
