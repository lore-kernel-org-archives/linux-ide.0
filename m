Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797232593;
	b=z6GqsEuVQLpz+ImMcfV74uk74oIXA9d404pS39PeWR7gdapkmevOfNrm6ACD+JgLUDiY
	 fy8KV61XAALkU0c50/UikpnLNosTO200uXPZbEPw8aZRM3ShOUY0AYmTvBvK4Zxp2KCm5
	 LDcg/TNXdKwGV//VgKF0P50xZsrCrfuzAlVgYjTUm5Ujf7mH0+FKN9Us/eTMJpVACrUmm
	 trTK+F+ABZ3xICJAsXk8IL11JM3z0ZnARMTF31uuCfA02qG5aQ5pcynVTO4Kco1vizIYZ
	 px/9Q6wIBeRmryb/gLmwPymB11x6Pdglms5wu9dRVxq4JGGibFs4LHeN7Du88re3NQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232593;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=tqjIzG/+9ztGVt5tgtnuRGaMd2GhmGUQ5XCtG93U+T8=;
	b=aYEHb0ENeN35wfxTKEODy2KRaljyZi4OIfCMni1GPtI7uMv6gCO3uRb/u8UZClLkXsZ1
	 f2ZKNUNnTQ4rTfw45ABWEIbtEinBOzwqL1foqEAhQABHSIorFR7YfkQKQ3Q/PZmg7JcXT
	 lv5iuuc/Mf7Wq12xxd8x6IzCvdzG0+XaTCVopAl4CmLVacS1J4T16nHzFjTl0R6jT840D
	 oSARMu3k3IohMIkubL4smp4Qcy27ywcfSKkDUQndwsk0Le38esM4gdV5gAFLWDO97hfET
	 uP5A8ZODzcj9qbGIPG6SpLNF+pFmuK1jvHfkaX1c0cuQO+5/J3lilr3kqopju6h8PCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=F+Uu5WJj;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD918606A31D
	for <linux-ide@vger.kernel.org>; Mon, 14 Dec 2026 07:16:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD918606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=F+Uu5WJj
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f04e3bf46dso24910015ad.2
        for <linux-ide@vger.kernel.org>; Sun, 13 Dec 2026 23:16:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797232592; x=1797837392; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tqjIzG/+9ztGVt5tgtnuRGaMd2GhmGUQ5XCtG93U+T8=;
        b=F+Uu5WJjmMpTs30I3GUECRtIs5YccjjCwTUFvwKf2WTaD1wix/YZ1KJYuN5QEktzCF
         9jeZEvTKE6h2As1JM1Kp3SK8wwoF7+RnQruz4ZY+qOSAQVuo6dUaTxn/OdzPXbqpJd84
         TiCMBtZqZW2Pu9PxA3muimjPxxjIJTNID9s2+ZtBBVzD8bXwdSVG1Z48xL07M9nztYyg
         He9Y/oeLqA8cmHGErzn6Al7kfce/w3CFgy4iIWLauDK7wyMdQGAdBJSQkPisTuDy0cVE
         nwtUSGXcgnI584Yr6tH4kGvNlJohYWfbba6pOb8VG3xzUaA/vSCpOOVjh1rJXy4AtH4f
         euvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797232592; x=1797837392;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tqjIzG/+9ztGVt5tgtnuRGaMd2GhmGUQ5XCtG93U+T8=;
        b=p85sb181zEQNCPckNwgrapzUsqNNWH2WDU7i7Wx7Vhd6lt7IoZQPvm6QMtgWq6RYHG
         32mTexs3vwFVK7lWyKnIY9/aEsrAedOJGDgo8xP1LTzM09ACyNw0kzWqoAFFEHm6xj+L
         f5yUJnwQEkT4A3AT6gwvXObbSB6VhDPwvhTEvsNZTyC00lX1aEBI0pZOid7sO95OruR1
         xNDdnui8ia+oTX0a0WouTHQxTNIXSHy1/z7JNbOFw9zXAxk84od0oP20dL8eNZ/wxS6u
         PSWFijeiJ/Zb32PM8xUVhBMwQ+kjyDqe453LD1W894DgKfhy/QqG8lxMtMaiJhPMe2nr
         nbgw==
X-Gm-Message-State: AB4q+uEQrHLCkuB+gEK+tnteWozm7hGJNqKog5pdOKIEdlxoHY+TfmIw
	kVaN9v4KYGN+bUcFXdiUyk/QG6NAvTKsp0Gy8evPBZh7e2ouCamPl6blfo4XLFyl1Dg=
X-Gm-Gg: AZFdTZdChW7AY83dgxx766wLr463Mbcwj3ezDNDwMPhGrcnBgMf+sFownfHvfisrozd
	39ukcDWO3FKuVc1et7mazyRbWc3e9gXeU5YB3UHa3EtUEYM1IQ0Vn5c35zfQVi0xm/K0R4Ex3aU
	SWrq5PJFsJKO+nwHziywxtZuRze/vYMxxlIx8sK3d9DSNv56etxj9htphFQ9soaZP4hnhCcZJSb
	XAR/3is+y6ZdPQbfRR/VmZmIRvhcCZicR0U65ftTFNUlgpLI/8ank08KHoollQAA5dKlzLFW3uN
	BWqHAXK6Qmw5ePBQ6BcBOoU3+0XVgZ4zRWBve+smSCD3+nBvBn02A85C1MsQWpZGwew9UniYo5H
	3kIuWKDzLoTR2DNfhOxUlCkhbULXm/NIzOJg2svgjnsoVPDals412FInjwGpnyzAAWbXNYffJ6+
	gIwomq1CXVB+jLh3OFWZco2rQdObEhCeg9pXS7BGifWgmV3lVosxZEpDVpPUwzyuizVlzwzvmaK
	0oKrhMBuk+1hKbEnUFEEtAetM5uBprGFF6Nc892fhCzJBOgWLL7Yvt0hWvkJr7CbWmIUu9chlSY
	vUcbq+5CpDz5jaSqZyrMoXM5df6gZV4=
X-Received: by 2002:a17:903:11c7:b0:2f1:6b63:14a9 with SMTP id d9443c01a7336-2f4a9212817mr43302505ad.4.1797232591736;
        Sun, 13 Dec 2026 23:16:31 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b82a61e6sm31616705ad.0.2026.12.13.23.16.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:16:30 -0800 (PST)
Date: Mon, 14 Dec 2026 12:46:28 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Damien Le Moal <dlemoal@kernel.org>
Cc: linux-ide@vger.kernel.org, Niklas Cassel <cassel@kernel.org>
Subject: Re: [PATCH] ata: pata_arasan_cf: delete
 include/linux/pata_arasan_cf_data.h
Message-ID: <ax-XzGcipTQLjZ0K@vireshk-B250M-D3H>
References: <20261214070138.102229-1-dlemoal@kernel.org>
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
In-Reply-To: <20261214070138.102229-1-dlemoal@kernel.org>

On 14-12-26, 16:01, Damien Le Moal wrote:
> The file include/linux/pata_arasan_cf_data.h defines he data structure
> arasan_cf_pdata together with some clock rates and the inline function
> set_arasan_cf_pdata(). This inline function is used nowhere and the data
> structure and clock rate macros used only in the driver code in
> drivers/ata/pata_arasan_cf.c.
> 
> Clean this up by moving the data structure definition directly in the
> driver file and deleting include/linux/pata_arasan_cf_data.h.
> 
> Signed-off-by: Damien Le Moal <dlemoal@kernel.org>
> ---
>  drivers/ata/pata_arasan_cf.c        | 24 ++++++++++++++-
>  include/linux/pata_arasan_cf_data.h | 47 -----------------------------
>  2 files changed, 23 insertions(+), 48 deletions(-)
>  delete mode 100644 include/linux/pata_arasan_cf_data.h

Acked-by: Viresh Kumar <viresh.kumar@linaro.org>

-- 
viresh
