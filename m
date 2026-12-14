Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797222997;
	b=MtcpsKJbyfJFMY679ZEGUBa32thw9rC3ppIXHVsO6OKpyhy1qN77pS7PrIMlseosIR3W
	 KMAZxMqniCF0388OJqFlf7dYdtCXNudfuym34Y4CV/kmnsmue84zTVzh3ZfZnHQFschjH
	 gLnzDw78gnREzXAODt6Z5uzm5VnIROYd8VdrA5646TEUYzATwddh1I//SS6rwEXtTa/Po
	 eVT3feqkoBuPkbxsMBQbjNzr9sjVAG8fJsx3lg3QhdCuW9hHnuatmx3FammL4Cvi6fIox
	 2DW1c5SrdqkK8OlYfdbW4aTfdhBO7+zGiSxRqB8AEA9xkDIwtw4zINRLXcCCBP7bKhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797222997;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Organization:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=s18Eccj/uYDwdbQQso9XGJC6XL9VbJmiqJbPzDn2Dok=;
	b=LoayZN1RMJ0wa/XjMXVTQ02gMhhRgO61RF/H2o1hY2XKdzKCKUjuuByhJz4+gDGAEm6g
	 CAqqWWmZjBprVaP7GJ7dc9O0ELWMrZwtogqrqKrNBqmnjwXGVjakNUuTXqD5XZFAYcqie
	 eTHOZ5433qNJHEkQr+wjIxTKoECxA5g427oVFk9RYTGiR0iPfP8byIG6cAcbwPFyVbzBv
	 Sv/nOSy/N5tm2I7jAQhwCermp+M++czR4CASh2wfgFJbHe8SN+xQ41cvHy/4WoFS7r6Bj
	 Ue5WOYDV4e0lRZ9H44P26fNk2/cvMo445jO+M+rpTlIJgdwHph3WDBdu8yHA3GKAFfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CPrYMo63;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B97A606A32D;
	Mon, 14 Dec 2026 04:36:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CPrYMo63
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5C4051F01566;
	Mon, 14 Dec 2026 04:36:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797222997;
	bh=s18Eccj/uYDwdbQQso9XGJC6XL9VbJmiqJbPzDn2Dok=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=CPrYMo63YVyjcyvcCtHWPxsPjOHw50Ho2f8w+42RHE/JDFHDYELiaNTYY0K+ZVdo4
	 PvZX+Ja09nE8jwa0YtBURDaYKXrlvhB5j7ARz5t5jeq+Lol0NjyCNoKtigKdMM52Fq
	 UqSOqRTO0o1n1y9y7/D9CuCXil7JZufJLBdtRZH+/Prg5cVKGFd7fAlYgvRDjY2jMg
	 KYKtfBINyXcyAWlkgUgzSnF21QxdZwlkjAnfZ1GzUFm9d2f8ko/FD/hb9KQnrOJw8v
	 +O6G4gcxDzUDsmxwG4z7kJVYgrTN1CvSF2iQ98S6cINVpTmoi9tkzDdW8bvmyU7kAu
	 aNwdMPP2VUNVg==
Message-ID: <8d30e864-9ce8-4ca8-a10e-42e879165092@kernel.org>
Date: Mon, 14 Dec 2026 13:36:34 +0900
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
Subject: Re: [PATCH] MAINTAINERS: Drop Viresh Kumar from pata_arasan_cf
To: Viresh Kumar <viresh.kumar@linaro.org>, Niklas Cassel <cassel@kernel.org>
Cc: linux-ide@vger.kernel.org, linux-kernel@vger.kernel.org
References: <130309a81e538de49b72cebf0776eda1e70e8725.1797222648.git.viresh.kumar@linaro.org>
Content-Language: en-US
From: Damien Le Moal <dlemoal@kernel.org>
Organization: Western Digital Research
In-Reply-To: <130309a81e538de49b72cebf0776eda1e70e8725.1797222648.git.viresh.kumar@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/14/26 13:33, Viresh Kumar wrote:
> I no longer have access to the hardware or time to maintain this
> driver. Remove myself from the maintainer list and mark the entry as
> Orphan.
> 
> Signed-off-by: Viresh Kumar <viresh.kumar@linaro.org>
> ---
>  MAINTAINERS | 3 +--
>  1 file changed, 1 insertion(+), 2 deletions(-)
> 
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 93abbb315065..95f8ba3cbec1 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -15216,9 +15216,8 @@ T:	git git://linuxtv.org/mkrufky/tuners.git
>  F:	drivers/media/dvb-frontends/lgdt3305.*
>  
>  LIBATA PATA ARASAN COMPACT FLASH CONTROLLER
> -M:	Viresh Kumar <vireshk@kernel.org>
>  L:	linux-ide@vger.kernel.org
> -S:	Maintained
> +S:	Orphan
>  F:	drivers/ata/pata_arasan_cf.c
>  F:	include/linux/pata_arasan_cf_data.h

Please change this to drop the entire entry and add
include/linux/pata_arasan_cf_data.h to the list of files for libata. Since the
code is part of libata, it is not "unmaintained". Niklas and I will continue
doing what is needed for this driver to at least compile cleanly.


-- 
Damien Le Moal
Western Digital Research
