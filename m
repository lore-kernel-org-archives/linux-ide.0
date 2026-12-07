Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796622988;
	b=kkdgnuXIi34hlqENX/X92mmTxTvMyZ57TwiZ5LwXBnPljvpoKK3TAKDBVeRsNxTBVM1E
	 r14jhORZ/hcw5o+3GHyta6tcSMOEizlB24uwF+x0S4P/65EtGtD0t++DP0ldfoqyYFbia
	 njsEXgWHFnl09GZetF7WIxtMmqLvjmlfwQao+q7GQ+j58aSPRivPPw8HoKbKfLabFKrCC
	 oeI+ckZ/P1pGM7r2RtrkqhpjA7IWEi+sc+anfhO3KhVDckREgdKOWVnz1mjxmV5KOTIMC
	 UonY6XdaPlGZ+OXL8NKKExRGyoxlgrVWNLS8i0hZeICU+bJfNaTzb2TGAJLYecSxSTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796622988;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=Xb0I0xxga3BQhiULwsWp8urDMmD1Z7TexjCFb03AMCU=;
	b=nbpkea3qEFsUPDQhLZePjhcdf2y0ms0gb3JWAZuXgnk3Mv1PPeW3b6yKBYIb91JMmKUT
	 OvbcGqjcoh6/6y6BH1e6U5v9IZXVxdpbanxlIjkycdCfcl3zXl7z9arzKw8ThgAsqZ3R0
	 xiJ4beSlqUKxoPTSFGEW1ykjeep4uHr5HvcWKi0yt8klczPXf0WkpOB2Yg9ZWNhtFhX0H
	 2pGpNO2ghnKrIxJsePKOyst312ikKsqwst3pJUFPp4XGNLFNQk+eK7w+dTS5dntXCy9ja
	 uW+JGLQPEC73Nsm8vgovXYhZnSRIZPX2dBRoNSxoQzTM/Zq46p1pjjrwb6tM10w/F1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HUQbbN2a;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41ADA606A31F
	for <linux-ide@vger.kernel.org>; Mon,  7 Dec 2026 05:56:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41ADA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HUQbbN2a
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1a2af4c8d00so3515769c88.0
        for <linux-ide@vger.kernel.org>; Sun, 06 Dec 2026 21:56:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796622987; x=1797227787; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Xb0I0xxga3BQhiULwsWp8urDMmD1Z7TexjCFb03AMCU=;
        b=HUQbbN2amw6X1qP8Lay1Y25eHkBqantSo9hCtzDG3nbS5wmz5nf8gHWjfHLa5hj7Ac
         D/AKNKOhQom2FA8u+426gzy/IxulKLTQBpcbQ6pzJ08m1DAZ1FeHDaENPdYPOpashmpF
         dlDerWIbTPpoTZ0RhC/L/b6+aIDsMrvbznG/xJ2YlimEEEM71iV4EejaWGFP5nFTaivJ
         SLaz7QI8RW5T0oF27sOQ3s89eWnyVDVMi/cFjIl77e+Z6UDUE3kH7MJhzC2aQszUK0TO
         Nfl+Gj65QJclbCDfosc3Sek9CDJM7umoVZ2SaU7EcK9nbIm2Tk9i83pSl2KgJlQFsij0
         iaQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796622987; x=1797227787;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xb0I0xxga3BQhiULwsWp8urDMmD1Z7TexjCFb03AMCU=;
        b=p3cIqdEc4AjoCLPTUwPFVyA2IA5y8qYmofvu+oVEfIIegvjCxeOi44zSaAh+JQ1Lgn
         omNfOXFtN3lOPbbZkJfGZymUtbyuM5a/PpFwsqLNSau4kbGb+eLQXdCdfhzpx9SH/4zz
         izVFqbD5pze2rIq8Q0x90P7MkdWWPpuuV2/1L6Y4FvjOLyyDJN1vURI0chAtRu3Yw+zL
         HCxhUdfYXbKYxelG/NdGkT32BoRQWn5u5waM1B2FY6iryFh8PiCCi1ZMe0LhD2eZ1tPG
         mV8oP/i65XTAauOJXIEJl/dKCg6VyUdmjhuGF3budoSmvgc9tm4+OdGOoKN1ocsmPzQP
         c2Og==
X-Gm-Message-State: APuU4Z8CqgpuQkXO0KWpok5JiT3977ILR1C8fWLiyzDI38b3Pi1EZ8gc
	jL3nLWoet0oTtzHV101DiDcXgdiEOqku6q1TivRaZohsn28z8G4qte1iYLBACRmShFM/7EjrpFl
	m2hbK
X-Gm-Gg: AZFdTZfJepbRLTW+9DuDybRrcOIjkE9dMCDxke4n8dKs/NORvGISAtG5ej94eolnKVA
	qmRWe0NQb1s7siIYJ22d594B6AhAOx59rr9x7q1Kbdz22VT1NH118nAAE/W4Oj4DyGfHgPonr8N
	iYItjv2gqg/myz5EPY7hSB0lyMXEmjKqqnUv+lY1SMMXGRwNPGJEmplJuWz822R/12jg4DfQwkc
	FR/QJuYqENHndw279tmLZymKqke6Z65R1gdY19/bo3CqoW/cs+pCVk6Z4qMviRfeVS3oeNs1mlm
	msHfSzzqq/P3FiygRmriSQfb4VQ7txnYGu3bqLWHAdQcNBG2UpCQjiX9aA0s4bU6JysHpo3LXXj
	N43yy/YlRlOL2wsVUufkNHin+KLnmMQP7MGa0b55NXZeSAbguoyHyu9iM+vrdkcByDQ9cN72Cri
	3mvk8jpMVDyN9bGOY1jcJ9D9KMiuEfZOPLeQfs0NH0C+8D0sWIeP4gJLMCmYvrzz/dTV1Spj3t9
	p4x0q77+xRHC88H6WVJLBDmHCW1f7UwJO5IvwujUElQzeIiQcYtamwNHrmdtjF0uY6DB5TUWsn2
	ojmIu9AOTIkX2KItDBCmAiq9I5Pw
X-Received: by 2002:a05:701a:c9c1:10b0:1af:2ba7:e44b with SMTP id a92af1059eb24-1b5d706b2f0mr8970417c88.3.1796622987138;
        Sun, 06 Dec 2026 21:56:27 -0800 (PST)
Received: from localhost ([122.172.83.31])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d646217esm28727550c88.11.2026.12.06.21.56.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 21:56:26 -0800 (PST)
Date: Mon, 7 Dec 2026 11:26:23 +0530
From: Viresh Kumar <viresh.kumar@linaro.org>
To: Ethan Nelson-Moore <enelsonmoore@gmail.com>
Cc: linux-ide@vger.kernel.org, Damien Le Moal <dlemoal@kernel.org>,
	Niklas Cassel <cassel@kernel.org>,
	Viresh Kumar <vireshk@kernel.org>
Subject: Re: [PATCH] ata: replace GPLv2 license headers with
 SPDX-License-Identifier
Message-ID: <axZKhxJ00Sug7SfX@vireshk-B250M-D3H>
References: <20261207032825.18486-1-enelsonmoore@gmail.com>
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
In-Reply-To: <20261207032825.18486-1-enelsonmoore@gmail.com>

On 06-12-26, 19:28, Ethan Nelson-Moore wrote:
> A few files in drivers/ata contain GPLv2 boilerplate text in their
> header comments. Replace this text with SPDX-License-Identifier
> comments. Also take the opportunity to remove the file name from the
> header of two files, which is bad form.
> 
> These changes were largely scripted.
> 
> Signed-off-by: Ethan Nelson-Moore <enelsonmoore@gmail.com>
> ---
>  drivers/ata/pata_arasan_cf.c | 7 +------

Acked-by: Viresh Kumar <viresh.kumar@linaro.org>

-- 
viresh
