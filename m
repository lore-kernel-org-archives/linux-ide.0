Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796150799;
	b=mRQdKnB6y8ju1KeDXmmeZzOraqzI98CaG+UFKmbXgKKfXM/hTKtWA0wuSVIad2UtUicY
	 KKdiKLPzQVKjA86lRFvHMerPPTSpEfAyJTbMSBCbs6L4mFafx90pR/IryCxIH1n8++qd5
	 e/ZOJajs+WP0VHs0WpsY1OAKht+LRubUOv4rZTsKsim01FtHbXvpPIIEoHEanma7SaVIq
	 sBiU0tiFmtEfT6O+7Wzu3zC0/5IyHX3cimG5cyDbOABK5Vch1e7d6wkKNYbAB82j+NdaF
	 1BX77i3m4Ps4sHXKhP7IL0lNqtKwPSS3oas5/049xGVHeB5UQnE+Ms6/vFeinhvalsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796150799;
	h=Received:DKIM-Signature:Received:X-Gm-Message-State:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:
	 X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=xJ3X9sZpWMS8jk5ANm105w7o+VHMGZQKK78iw88crHE=;
	b=46veS6YQzCNj2BdT9wlHQfFqalmQ9BtVhjOZcfB8Ceo6hk6DcktJqa62RzpeixdM9Rlk
	 U5buHAlG5BdWu7lP461JW6H4hDhYNS0woW5MRCUm2RUc6RFOkpt16lnBqQ8Wbdni7Pgp6
	 sgMtOM+kzd3PPmRKpQyAg7DFms4kD5B3whlphob4B2dL244h1OdPvhqrIi4VBBA8T2SXM
	 KOqPt5ux2JiVt8ldIrYrhgLGgcP8qSlpihq23AoQixXgxzUqE6g6EDT6u76CmCrRydGmx
	 FRjEicMjM8+9SK/qPoXtL55KfiDhIy04IJqJFqpbbhWTDRjQWHEUpO11OKN2HWzp1TA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PAqkRmmZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 548A6606A31A
	for <linux-ide@vger.kernel.org>; Tue,  1 Dec 2026 18:46:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PAqkRmmZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC4171F00898
	for <linux-ide@vger.kernel.org>; Tue,  1 Dec 2026 18:46:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796150799;
	bh=xJ3X9sZpWMS8jk5ANm105w7o+VHMGZQKK78iw88crHE=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=PAqkRmmZACkvVOLKi4ZX+jZ/lGmp7sneYhF3m1YcwetyqnagRWir2DBmuUHc580vJ
	 9ssYBSVLhVRrvjqPl1RJZkZ7fgbhqHlRw8cOEIoZ40QJJqEts2oXkfg+Ph8+w6FIxx
	 pDv+20+DOyBswHlOgwbhOgsuDMrAh/NLOSiA7liTQVAMflTQrACdw4+ZcLIfZOdvoO
	 ak0whKiWW8+UzO73gAmEwuXEk7oFjNA+X8O5L1FEWGO5K5KHBQSl9qPSdTBtFkta+x
	 C/M+M9Hx75XQVWSRXVqLtBA2LcjYnxDkFNlhNy88ncoW23xmkXM449JgmxFO0QJzpy
	 gi57U6UHz1uUg==
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c158c4c15fso13805364e87.1
        for <linux-ide@vger.kernel.org>; Tue, 01 Dec 2026 10:46:38 -0800 (PST)
X-Gm-Message-State: APuU4Z+FIfs468zXn74qcxkVuA6cmMjNGxtWFEcPlbVSj3yRizAxla9y
	+LodQh30aZWBscD3c0egAN9ivX79wttt2GgMhYRbFNSsIP2BYIoo+b7Wm7eKLW430LvDE7bEHaL
	RHD4DGutQhUPbET60cY2JdjnXXpd7MkE=
X-Received: by 2002:a05:6512:3087:b0:5bf:f6c1:430c with SMTP id
 2adb3069b0e04-5c1b7bc999dmr9432956e87.8.1796150797783; Tue, 01 Dec 2026
 10:46:37 -0800 (PST)
X-Mailing-List: linux-ide@vger.kernel.org
List-Id: <linux-ide.vger.kernel.org>
List-Post: <mailto:linux-ide@vger.kernel.org>
List-Help: <mailto:linux-ide+help@vger.kernel.org>
List-Subscribe: <mailto:linux-ide+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-ide+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-ide+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127181619.183139-1-artem122novak@gmail.com> <20261127181619.183139-5-artem122novak@gmail.com>
In-Reply-To: <20261127181619.183139-5-artem122novak@gmail.com>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 19:46:24 +0100
X-Gmail-Original-Message-ID: <CAD++jL=ohnmXRqsVeie00Qy4bZqgK4RkBCb4dN79LTxF4zrztg@mail.gmail.com>
X-Gm-Features: Aa3M54rtuhEotSSf2vFHY5IflnvwHkRobT0tyqrBQ8N11QWURI_gCO4jV9GEDm0
Message-ID: <CAD++jL=ohnmXRqsVeie00Qy4bZqgK4RkBCb4dN79LTxF4zrztg@mail.gmail.com>
Subject: Re: [PATCH v4 4/4] ata: sata_gemini: add missing newlines to error messages
To: Artem Novak <artem122novak@gmail.com>
Cc: linux-ide@vger.kernel.org, dlemoal@kernel.org, cassel@kernel.org, 
	vireshk@kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 27, 2026 at 7:16=E2=80=AFPM Artem Novak <artem122novak@gmail.co=
m> wrote:

> Terminate the SATA clock lookup error messages with newlines
> to keep kernel log messages properly separated.
>
> Signed-off-by: Artem Novak <artem122novak@gmail.com>
> Reviewed-by: Damien Le Moal <dlemoal@kernel.org>

Reviewed-by: Linus Walleij <linusw@kernel.org>

Yours,
Linus Walleij
