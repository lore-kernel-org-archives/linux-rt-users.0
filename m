Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444441;
	b=xJOsnnJAs6XXQOi2EtoTZfstiwteOjUUVTKkrLlpq/OJATPInu3L8K8C+dz7vpffatgm
	 +xiWYE5TQXXQa7zsfwJ5MGElU9U1qEjOe7qY6ruLGFSYweHBzwZkXeFPUKKDRggZ/+JOu
	 2YQE/0eM4Ig16yb4Z+Ay8ZccUSzOu+S2YAEfLA5MEbaQwNa1nzSEV587vU+ZqqV97fyz3
	 34yLIkss43bCFigsB5N+qKBrUzN4YIH5Kun2/c3m3IY+4L5/05jvZg2eIO0ZTd3kkHRVk
	 AfKoAy5OCwY/JeMcQ651A8wMauCx7WhZqW0xqZnEwzpSO++aJLMPKDQc369ZuyHcFEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=IZyUGXu204GNeqDLFsy9k4AV81ahPZZ2ATVsfuVPUb0=;
	b=2mFqWBDkQr6fM/YvsXhbnNhyBPwoA/k2+fMwld2CGGG0pCPzDm/RTO4kexNZIMX4yXhk
	 o89ycajIYj4q5ir7+38slyKZ4TwD9/tZ2uGPx+mvbIBYZfO2L91ldt1dJ6rLa7d1Wr8pA
	 ySRITvXsU8kmAcIgxpLD+WgLjazfP3H0AUVfRWxHVec8uyyp+igPJhrz/kpKb0y/U5MzO
	 EN4P0OMx8ap/qBX7hN0NM2790Q2voGDeS9mXsDBpz5wYVJoFoUFQdAUraKfxd37+u3keN
	 ridxRyTeTNqQkVTTYnX9XyDV0CP0UUo4WIb1k1bPnn8E36w/ZaP3GQHI8hjMbyUDGMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=redhat.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ino6jCJS;
	arc=none smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02D44606A6AB
	for <linux-rt-users@vger.kernel.org>; Wed, 16 Dec 2026 18:07:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02D44606A6AB
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ino6jCJS
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-9213922de73so28839956d6.1
        for <linux-rt-users@vger.kernel.org>; Wed, 16 Dec 2026 10:07:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797444431; x=1798049231; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=IZyUGXu204GNeqDLFsy9k4AV81ahPZZ2ATVsfuVPUb0=;
        b=Ino6jCJSHTKtwHEt7UQCkMH/uUrbfVnbUKYJVXilBL658aA9if+sWG+DY2B0/BQ4/9
         Ql8Csrkxly5WmyMw6viNl1LyJkmH8mRXrbk60ukDS+sFZGqrqKY3hPQcWrTcep9ld20o
         0HxLgN9NmeDGIkYO4KaaRB0OV1Wa11Gv7L6C7xMnnXg5VG9toUnibUiVRmBSvebcKiGB
         L5LK3Ae0e5DCo48eBzmVDIiz3GQ1K33WLj3m4bTRRzUeHH02lFpEckLeDNC7nZHbac1F
         B7ZsMjMe33ub1CzcgcyKW3N1kr3XZ74D50qjn3sfH6H8zlbu1Cwm/NPuTEEkw9nJA4P8
         yy0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797444431; x=1798049231;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IZyUGXu204GNeqDLFsy9k4AV81ahPZZ2ATVsfuVPUb0=;
        b=u7LG2mU6gQC2yZk4LUkDtrXVg2tLlWFJATY/gsiS8Dil3F5iYbhSbI/cmiliUy/D+n
         Ll8n6h9y/D2jDxrI7Qsmb2eDkZO39uNru6kpDIwZ2s1GaNeJMFlJv1EOOoUDoQkL16vC
         a2VCqt3Qn18e8AX0xJ/6WYTK4VJ8jFIvCyoOhAKzQQHMdwyTSaZyH5BrXAwkHQNXzCl2
         +A9PcPSwJYW0JABdfdU7JCAqEL2EvE0xDMBXlNysusJ0AY+wTUwRG8vfx6xEWxZrk47r
         ZbITMA3bzhtuJiPVPPlSR+9C4GcrOSqg0rt3tY3vXayjuPROtGkdtYQ1OoRTwA86515r
         Cd8g==
X-Gm-Message-State: AB4q+uHfRthr4qaBDX8C/+ygZFMWgO/r0Lf5pylSdKuJsRnTaKOwAOLW
	aEp5bTHrZd9VnqhsxL1krkM7vUITjml/vaki7nw/vgjvjKpSqwd8fNjF
X-Gm-Gg: AZFdTZcYV3cVYHGGJzRQYCbn6dTKnKkFFjYhPomTkUhYZiP+z1mJ+6ajU+4GaBSFw8S
	xDm7RWa6u3L3VQF00TlMVSeITRAfee1rgd0xGje2I4tCZzhkw+pFvzrU+LZz2Vrw+UcivsdjxJI
	PiKLMRRvuLhF+pObVyaELv7ZRmNLgWKYJN0tiYqhvmPm/rTaFrLkn5dCMOrozH47KuV/0gzv5bm
	02kRTDOmQ0HdahNQXQCNHMCSPfvgrpTXBqwn8xJfPMlY5IRwfyr7bZt/lV7MEny2rRCzovovuow
	jltlWDRu5gkLYg3K8aYcymb4GGCON3jBnz2CnP+O6VZerHlWnoyxlXRqMUI1qrzqeiB9uOk08rD
	U0WOgAoNFUDr63Vu7Q+cgT2NZGa09SWB/mQXlMKc+HyUwkptTyzZbVVM5tPEVhFV1n8flZgrlcS
	/eIvmIeHxLGUb9iFPEiF1qiuJk0l8bRRM+YHZR9I/aIBhYH9xzBVGToCL9jik6fJqG/Z0e6EMKj
	wRIe1zPV5NeJH6qS6+VYvnxkKcJZXXeqXgXgjOrIv5y0+kXV8G3t2cHTA20haALqEfPLyhlsSDu
	Z/CEXi6dnFfpoXAbLdWnI/+46GskqhUskHrUHwj/hmqA+O2+MGl2ZeKj43CvIyun6/dQVVx/DdG
	ACr0I1C2DNc59DRGl7ecQT863fg==
X-Received: by 2002:a05:6214:2c01:b0:921:3dda:a7a7 with SMTP id 6a1803df08f44-924355ca865mr68028766d6.5.1797444430889;
        Wed, 16 Dec 2026 10:07:10 -0800 (PST)
Received: from brigit ([174.88.40.130])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924355bda88sm23700826d6.5.2026.12.16.10.07.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 10:07:10 -0800 (PST)
Sender: John Kacur <jkacur@gmail.com>
From: John Kacur <jkacur@redhat.com>
To: Luke Yang <luyang@redhat.com>
Cc: linux-rt-users@vger.kernel.org
Subject: Re: [PATCH 4/8] python-linux-procfs: Remove dead code from setup.py
Date: Wed, 16 Dec 2026 13:06:48 -0500
Message-ID: <20261216180652.68092-4-jkacur@redhat.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215220604.1322180-5-luyang@redhat.com>
References: <20261215220604.1322180-1-luyang@redhat.com> <20261215220604.1322180-5-luyang@redhat.com>
X-Mailing-List: linux-rt-users@vger.kernel.org
List-Id: <linux-rt-users.vger.kernel.org>
List-Post: <mailto:linux-rt-users@vger.kernel.org>
List-Help: <mailto:linux-rt-users+help@vger.kernel.org>
List-Subscribe: <mailto:linux-rt-users+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-rt-users+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-rt-users+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue, 15 Dec 2026 17:06:00 -0500, Luke Yang wrote:
> python-linux-procfs: Remove dead code from setup.py

Signed-off-by: John Kacur <jkacur@redhat.com>
