Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796719966;
	b=vlhNsWjAqYJoGNxSHcKsJqYYnAwiAxO89/yNVOYjiVeba2lArq/xjxQ3qg0qrbM4rqr4
	 Zepvfs6QXGGbt/l9zkUxQzts75SHmYkQkPBAdPf6mP4I1HQVbW9By2W/mQ7VBP+G9VaAe
	 r0YNQMm3DeVYMONjcmmtmmYZH2idR4ts+37+6YUnuXD3jjFFySuhR7z9DA13WQSthee1z
	 99glRYaRiQUvVhJ+pQIwJfnyjApgiYENeE9CJW1lwnpGTdX356LpzP4pSMhmCUplVG0F3
	 2ka0lkJNVfVY2BybP4yiUipQvg1K5JoXV2lav/ndC2Tv5ODbyjxdHrf5N3f2JbDI/dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796719966;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=x35w+lYwoqMRFbGOOugGJxmfZCiUBkcqxchqGP7NB4Y=;
	b=gb/YRiReMSFwsxsh4aMZ904UK+RwpdClxlC6Mujl4t+3av4t+T7YEu81bEK8P5oeFTir
	 dXIEtek5s4Skz2FB3bkjhOFmLjK7dr23o9HFedALqyzmKGke2CV5Tit8I60PZN5AaKDI8
	 uI9tbis07NNPF/dxI1lFFINGar1oNJSu6nC4FaSJWS7rRG5y6VpmrQzkpVAmVo+Lo7R5x
	 N/mXDlz1wDwVDs4WYp8KL5bNDK4D9BxQu47a63nva6FCjJFXooW13IkV2G/iqDI4LoIvn
	 w/TPTTAh8SPllsp2cC67fDMWT87WhfiwycxzQllq0dCSPhhXmSyxYEsunUo5b4kJ9bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Er1BiE6x;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C478606A31D;
	Tue,  8 Dec 2026 08:52:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Er1BiE6x
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C49381F0092B;
	Tue,  8 Dec 2026 08:52:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796719966;
	bh=x35w+lYwoqMRFbGOOugGJxmfZCiUBkcqxchqGP7NB4Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Er1BiE6x+jNXEDo397ezbn457zD6MzYu3USeEyWXSqT/2qhtYuF/3YwtyqHF/r9mT
	 VSc/Tb1z/V0RuULx+2OGM4Xjl/6DnHwHqRBgTcXVBupcqYqyKSZMNcIkuInCbU/7gY
	 yTTPnHqg3uPJQfr1WxcucF/06Wwde4fgbXhydk2CLXn5793uhDf82rEcjz7+J5ZHVy
	 bN5MGpAwgeAkfkA2Fe0p8ovuaaCrHiMEQpvjKOFpBRH5XF9kWD0I/8g9bV81u80ZBj
	 RBSvK4qHv8bJywaxSoMJD/C143i3FpJnLxlW97PUhYah/zwuBFeGV91TP5NuTF/RL2
	 EpozQwc42Bfvw==
Date: Tue, 8 Dec 2026 09:52:42 +0100
From: Niklas Cassel <cassel@kernel.org>
To: Josh Triplett <josh@joshtriplett.org>
Cc: Damien Le Moal <dlemoal@kernel.org>, Jean Delvare <jdelvare@suse.com>,
	linux-ide@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] dmi: dmi_get_date: Always use DMI_BIOS_DATE
Message-ID: <axfFWk5OzwvOVxDq@ryzen>
References: <7a6590b335a729ff526503307cd14cbfb72a7b7b.1796585183.git.josh@joshtriplett.org>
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
In-Reply-To: <7a6590b335a729ff526503307cd14cbfb72a7b7b.1796585183.git.josh@joshtriplett.org>

On Sun, Dec 06, 2026 at 11:27:44AM -0800, Josh Triplett wrote:
> `dmi_get_date` supports passing in a DMI field, but every caller in the
> kernel uses exclusively DMI_BIOS_DATE. Rename it to `dmi_get_bios_date`
> and drop the `field` argument.
> 
> Signed-off-by: Josh Triplett <josh@joshtriplett.org>

I assume this will go via Jean's DMI git tree, thus:

Acked-by: Niklas Cassel <cassel@kernel.org>
