Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796150742;
	b=uuYek+IvBT934yybQkWeQbC07DGpvlc6JbDWXIfjgfANiFtHY/TrM1fnNKxOMwQMkaIt
	 Y0C7+G9EOeXo08nQpNeQ8hPikC12Gfd4RQrVdctrWxgIc7KvbosjWzFJUvAgOFkHfZlM3
	 +ZtW1CG1bF2vIDY//1K8Q1ATHbLpS0w56a0hPzrlBqMAnaYHHrVX7oQmSboXcb5Erkh+g
	 nPjaEJrT9bS9yk5vAyzn7d561WtvKnawLiLNJF19ohWrH/7WRVbX3qlYtJzeUSn5krSUO
	 +CbuL+joa5O8ceh00QuaQay3JEAcCHOvAnGQ34vSDhKrWlYEl1ymKz5h4R9RPMJJxTg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796150742;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=CprN3gDQjqolvlZTG0d6cLHNBHpKY35ARkoNZQdpxZ4=;
	b=hjhJi1LlH4z4nt4DAfkrJ9cpMA/nYVHHfPeXgDmp5GWe4kxbLSc+9NknvKQKzjdB11gw
	 FYEWb6s4ZOcQRoL6ve1dLnlYR63YkbYnEU83VVpgnO3kQLIeqGT289/igXsFcbgP3h3CH
	 ZLe8AvymfBRaoUM2xYjen0pJZeIcAaqxT60O5edfs9lsJyGBHQEK+841SX8cPGC3HQd5i
	 qIMwoxJGG+mLWZNCVCnksmnDYIsOAUZw6YGuu+UZLDcOUgCJHIxQC7RTum1aA401HTnpS
	 ej5xzUt3dsgh1Bc00iVKE14T/EpFC3aYGaGDXoiGqVnYvYUEW98ZtsxeYNrOdzS9Qtg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QDbFzL4O;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7B42606A31A
	for <linux-ide@vger.kernel.org>; Tue,  1 Dec 2026 18:45:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7B42606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QDbFzL4O
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-9213fddb596so91638656d6.2
        for <linux-ide@vger.kernel.org>; Tue, 01 Dec 2026 10:45:41 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796150741; cv=none;
        d=google.com; s=arc-20260327;
        b=kc4ADr2DWq7CKd6teQCmhMzfxV8YTp9rCQBgVtvoIM6Cb+msiseNH24euf/pmLpmIT
         ENxq0qF/tbNdsKOPYLZ/mO9SDiPnbN8BBLX9YBN3sGff2OMTys3bUvO2kdd3paX8Qwwr
         Pes5uSUuFz+4He0bVtcUriYJDCcobL7MXZo6hCvNz3jDIz9sBWoOijdsKFzeUhMV6ACb
         ubgRe1CPp9OkbwS0rt2KxLa+ZttMDEBUof1FgbnOoEec193IXSn+ynRo19lRdaG/fDMM
         BazX4c6s4XPKrVbpfO6gVyJOekaxRx28Osu4FuV+srZq9shrEUHxv7ShC6cc97d7RtFI
         t/Wg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=CprN3gDQjqolvlZTG0d6cLHNBHpKY35ARkoNZQdpxZ4=;
        fh=hYUg4M3iAwdICQRv2ZVgQat0GbmGetzjvWKILI+DKOc=;
        b=oJtGF45aQJYfdH3lcEbC1rrY9ROaOpWS5tDDYU8TSP3WJkFLSMZXbY+CXRrCXVM2Re
         DGi9QEJ9T4SqRZgi536XwZP4vAo+9aCeusUb+xHj0Xq0TAl6a4Da8/aheWuohA4TT+Y/
         1OHDFDuzWYL5hiTMXldTLpWth/dXb7543Idk1WvaYrC4bpxjaxr/TWDNJD2ZfFvMd8YZ
         Nj/NofueixfCGZOcHMzZeUNsrNTZiD+ESLvhR1b+Mf9GRKL+3E/SECU7VPpdKEG2u9t2
         YlJlkJd9IruUJd2ZzBQgbVe6TfZFMaD+TJyRpAuN12XNuCgZgDQqW9I/uSrT+q92gEBg
         o5Vg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796150741; x=1796755541; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=CprN3gDQjqolvlZTG0d6cLHNBHpKY35ARkoNZQdpxZ4=;
        b=QDbFzL4OoAcobG5qkqTRIaaOYjVYxZJh6pCgiLh0uCYf5o4TlcYOEj8/e1YcHUB7UP
         B6qKFeL5CGdgsJNJ1itYlDGin/OiPB4QpKB00++OXafJgsPMTbrpBqwtbsNCigHt89mG
         5t8d126kDKw1Cs/qFN1PFR5olMp1e/deslAuVr1SmxVouOnGTQVTGG+IzGxCi/+a70eI
         ab1t/7imJ67eDPiexexPd2uIUjzCCWY8v9seImTx47MvUWcWTbY6g2JBTZYcFaHUxJo2
         bZ97RsoP1oileEA7TXxNRuoHEMtmqR8ORo1UTWydRzpYSv9csoakuLM9/H8myw20vQSw
         YNqQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796150741; x=1796755541;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CprN3gDQjqolvlZTG0d6cLHNBHpKY35ARkoNZQdpxZ4=;
        b=Vs+MgzN3tkDDtJ0/bq7QURgvrEHeFwo9nXoYIr8yU5jmSFF/LcAPVGwbsXbXaVPsLO
         VkcjuVNpPWwl1Fys3OetsrI7dqyDmndwJFPq0MUk0nCHxMVCpM6SRPXqQ/ceFJeJ9qFj
         dedE8n2QO30m45YT45CXFa0Y4NqezHHvxbshWND+ShhZujUTbrBv8V+9d78bDUHhjcIK
         TfIBFr0N0iScwek0hGcc19BO7+LdcVW5NlLmmXPPAZXhlrKwX7SMrJhWBJBMXgfKMYdy
         jSSNbSB2CCe6PqG8s8xaOow+P00zrs7R0Vb0903BsYHLfhWefilkJvzVM+JgiRQ56Onm
         4bwA==
X-Forwarded-Encrypted: i=1; AL+hErGCH0zq2iI74WPdOGS5d1yDl8d4p3hnnBYtAaUdPZ6X3X96V2C825rpV+/qJ8kbU8bvQaHiF1zDtn0=@vger.kernel.org
X-Gm-Message-State: APuU4Z831Veto2tofWzvUWs70EUy8OL1mJcXYQsEmliuh+rUwkpuavBm
	TNPDWZVtNL6jUdZgqGVyx7vw8z4fjQx1iSS+gfCAXCMArVHodvnjZVRSxymT5v19BnfzziBaYxr
	z4qpTm9TenVQcEH4rVu69TU3IVAjW9oo=
X-Gm-Gg: AZFdTZdve2CQgJ9nNZOT+46Ddxd9onkpSlTPm8P4YaL9tF3Hi3eG2kCJ5jnKhhCMIPP
	a7ALupXlBj4Cxtp/QS9b7cEKQiNDu3/oUNUYFzvcrDb/RD1AnoWRuxPtN8MeHwe0jQGqEsSVgp6
	4RSIBvXJFPOi3pfphoihkbaemyuN3gA5HAcPLj3TctyI67krGKDn/yXUNwGZPG16jmD3Gdj6UJE
	S8pkb16HWCWijOUGMNGvrv29XGdOwBl/fL1y1cNtJmzvBIP50o5lU9qxVpfP7kJ2W3/j8IPg4Me
	tweeSe9MUUrEc5yKzovctdWnbiojglKud414jHGNYaaArMwylLAR8bRHSsR380Tw6uVnJykdEsW
	VaBccXl5u6UopLKEGaO2Gdh+IbP88aAjlSET4
X-Received: by 2002:ad4:5d4a:0:b0:921:337c:a5dc with SMTP id
 6a1803df08f44-921b9b63cacmr71198716d6.44.1796150740748; Tue, 01 Dec 2026
 10:45:40 -0800 (PST)
X-Mailing-List: linux-ide@vger.kernel.org
List-Id: <linux-ide.vger.kernel.org>
List-Post: <mailto:linux-ide@vger.kernel.org>
List-Help: <mailto:linux-ide+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ide+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ide+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ide+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126214433.38317-1-artem122novak@gmail.com>
 <20261126214433.38317-5-artem122novak@gmail.com> <CAD++jLnD=uzq83w+x4CvY=1YwvnJZyqghFRxRLd0wyyBkAiK2Q@mail.gmail.com>
In-Reply-To: <CAD++jLnD=uzq83w+x4CvY=1YwvnJZyqghFRxRLd0wyyBkAiK2Q@mail.gmail.com>
From: Artem Novak <artem122novak@gmail.com>
Date: Tue, 1 Dec 2026 12:45:28 -0600
X-Gm-Features: Aa3M54rDX7Dn_wvMDwjfEXGYw1vg6ubbydUPUk_f-guoAp7UDq7wf20C5o-JLg4
Message-ID: <CAPufuhYkB3dmq_Y_WHND9g9vuJmpcnUu7naLNU5v63xOC3nd2Q@mail.gmail.com>
Subject: Re: [PATCH v2 4/4] ata: sata_gemini: add missing newlines to error messages
To: Linus Walleij <linusw@kernel.org>
Cc: dlemoal@kernel.org, cassel@kernel.org, linus.walleij@linaro.org, 
	viresh.kumar@linaro.org, linux-ide@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Linus,

On Tue, Dec 1, 2026 at 12:37=E2=80=AFPM Linus Walleij <linusw@kernel.org> w=
rote:
>
> On Thu, Nov 26, 2026 at 10:44=E2=80=AFPM Artem Novak <artem122novak@gmail=
.com> wrote:
>
> > Terminate the SATA clock lookup error messages with newlines
> > to keep kernel log messages properly separated.
> >
> > Signed-off-by: Artem Novak <artem122novak@gmail.com>
>
> Reviewed-by: Linus Walleij <linusw@kernel.org>
>
> Yours,
> Linus Walleij

The v5 series were applied by Niklas Cassel.

[1/4] ata: pata_arasan_cf: add missing newline to warning
      https://git.kernel.org/libata/linux/c/05b02318
[2/4] ata: pata_pxa: add missing newline to DMA warning
      https://git.kernel.org/libata/linux/c/83b0d498
[3/4] ata: sata_dwc_460ex: add missing newlines to error messages
      https://git.kernel.org/libata/linux/c/1d28e4f9
[4/4] ata: sata_gemini: add missing newlines to error messages
      https://git.kernel.org/libata/linux/c/d8f7cc53
