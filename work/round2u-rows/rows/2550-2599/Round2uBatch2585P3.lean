import Round2uBatch2585Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2585G144 : Budget r2585Packed 2585 r2585Den 2304 16 1 := by decide +kernel
private theorem r2585G145 : Budget r2585Packed 2585 r2585Den 2320 16 1 := by decide +kernel
private theorem r2585G146 : Budget r2585Packed 2585 r2585Den 2336 16 1 := by decide +kernel
private theorem r2585G147 : Budget r2585Packed 2585 r2585Den 2352 16 1 := by decide +kernel
private theorem r2585G148 : Budget r2585Packed 2585 r2585Den 2368 16 1 := by decide +kernel
private theorem r2585G149 : Budget r2585Packed 2585 r2585Den 2384 16 52 := by decide +kernel
private theorem r2585G150 : Budget r2585Packed 2585 r2585Den 2400 16 64 := by decide +kernel
private theorem r2585G151 : Budget r2585Packed 2585 r2585Den 2416 16 46 := by decide +kernel
private theorem r2585G152 : Budget r2585Packed 2585 r2585Den 2432 16 45 := by decide +kernel
private theorem r2585G153 : Budget r2585Packed 2585 r2585Den 2448 16 58 := by decide +kernel
private theorem r2585G154 : Budget r2585Packed 2585 r2585Den 2464 16 31 := by decide +kernel
private theorem r2585G155 : Budget r2585Packed 2585 r2585Den 2480 16 18 := by decide +kernel
private theorem r2585G156 : Budget r2585Packed 2585 r2585Den 2496 16 42 := by decide +kernel
private theorem r2585G157 : Budget r2585Packed 2585 r2585Den 2512 16 33 := by decide +kernel
private theorem r2585G158 : Budget r2585Packed 2585 r2585Den 2528 16 79 := by decide +kernel
private theorem r2585G159 : Budget r2585Packed 2585 r2585Den 2544 16 115 := by decide +kernel
private theorem r2585G160 : Budget r2585Packed 2585 r2585Den 2560 16 133 := by decide +kernel
private theorem r2585G161 : Budget r2585Packed 2585 r2585Den 2576 16 108 := by decide +kernel
private theorem r2585G162 : Budget r2585Packed 2585 r2585Den 2592 16 154 := by decide +kernel
private theorem r2585G163 : Budget r2585Packed 2585 r2585Den 2608 16 289 := by decide +kernel
private theorem r2585G164 : Budget r2585Packed 2585 r2585Den 2624 16 172 := by decide +kernel
private theorem r2585G165 : Budget r2585Packed 2585 r2585Den 2640 16 386 := by decide +kernel
private theorem r2585G166 : Budget r2585Packed 2585 r2585Den 2656 16 437 := by decide +kernel
private theorem r2585G167 : Budget r2585Packed 2585 r2585Den 2672 16 246 := by decide +kernel
private theorem r2585G168 : Budget r2585Packed 2585 r2585Den 2688 16 7 := by decide +kernel
private theorem r2585G169 : Budget r2585Packed 2585 r2585Den 2704 4 0 := by decide +kernel
private theorem r2585S2304N32 : Budget r2585Packed 2585 r2585Den 2304 32 2 := @join r2585Packed 2585 r2585Den 2304 16 16 1 1 r2585G144 r2585G145
private theorem r2585S2336N32 : Budget r2585Packed 2585 r2585Den 2336 32 2 := @join r2585Packed 2585 r2585Den 2336 16 16 1 1 r2585G146 r2585G147
private theorem r2585S2368N32 : Budget r2585Packed 2585 r2585Den 2368 32 53 := @join r2585Packed 2585 r2585Den 2368 16 16 1 52 r2585G148 r2585G149
private theorem r2585S2400N32 : Budget r2585Packed 2585 r2585Den 2400 32 110 := @join r2585Packed 2585 r2585Den 2400 16 16 64 46 r2585G150 r2585G151
private theorem r2585S2432N32 : Budget r2585Packed 2585 r2585Den 2432 32 103 := @join r2585Packed 2585 r2585Den 2432 16 16 45 58 r2585G152 r2585G153
private theorem r2585S2464N32 : Budget r2585Packed 2585 r2585Den 2464 32 49 := @join r2585Packed 2585 r2585Den 2464 16 16 31 18 r2585G154 r2585G155
private theorem r2585S2496N32 : Budget r2585Packed 2585 r2585Den 2496 32 75 := @join r2585Packed 2585 r2585Den 2496 16 16 42 33 r2585G156 r2585G157
private theorem r2585S2528N32 : Budget r2585Packed 2585 r2585Den 2528 32 194 := @join r2585Packed 2585 r2585Den 2528 16 16 79 115 r2585G158 r2585G159
private theorem r2585S2560N32 : Budget r2585Packed 2585 r2585Den 2560 32 241 := @join r2585Packed 2585 r2585Den 2560 16 16 133 108 r2585G160 r2585G161
private theorem r2585S2592N32 : Budget r2585Packed 2585 r2585Den 2592 32 443 := @join r2585Packed 2585 r2585Den 2592 16 16 154 289 r2585G162 r2585G163
private theorem r2585S2624N32 : Budget r2585Packed 2585 r2585Den 2624 32 558 := @join r2585Packed 2585 r2585Den 2624 16 16 172 386 r2585G164 r2585G165
private theorem r2585S2656N32 : Budget r2585Packed 2585 r2585Den 2656 32 683 := @join r2585Packed 2585 r2585Den 2656 16 16 437 246 r2585G166 r2585G167
private theorem r2585S2688N20 : Budget r2585Packed 2585 r2585Den 2688 20 7 := @join r2585Packed 2585 r2585Den 2688 16 4 7 0 r2585G168 r2585G169
private theorem r2585S2304N64 : Budget r2585Packed 2585 r2585Den 2304 64 4 := @join r2585Packed 2585 r2585Den 2304 32 32 2 2 r2585S2304N32 r2585S2336N32
private theorem r2585S2368N64 : Budget r2585Packed 2585 r2585Den 2368 64 163 := @join r2585Packed 2585 r2585Den 2368 32 32 53 110 r2585S2368N32 r2585S2400N32
private theorem r2585S2432N64 : Budget r2585Packed 2585 r2585Den 2432 64 152 := @join r2585Packed 2585 r2585Den 2432 32 32 103 49 r2585S2432N32 r2585S2464N32
private theorem r2585S2496N64 : Budget r2585Packed 2585 r2585Den 2496 64 269 := @join r2585Packed 2585 r2585Den 2496 32 32 75 194 r2585S2496N32 r2585S2528N32
private theorem r2585S2560N64 : Budget r2585Packed 2585 r2585Den 2560 64 684 := @join r2585Packed 2585 r2585Den 2560 32 32 241 443 r2585S2560N32 r2585S2592N32
private theorem r2585S2624N64 : Budget r2585Packed 2585 r2585Den 2624 64 1241 := @join r2585Packed 2585 r2585Den 2624 32 32 558 683 r2585S2624N32 r2585S2656N32
private theorem r2585S2304N128 : Budget r2585Packed 2585 r2585Den 2304 128 167 := @join r2585Packed 2585 r2585Den 2304 64 64 4 163 r2585S2304N64 r2585S2368N64
private theorem r2585S2432N128 : Budget r2585Packed 2585 r2585Den 2432 128 421 := @join r2585Packed 2585 r2585Den 2432 64 64 152 269 r2585S2432N64 r2585S2496N64
private theorem r2585S2560N128 : Budget r2585Packed 2585 r2585Den 2560 128 1925 := @join r2585Packed 2585 r2585Den 2560 64 64 684 1241 r2585S2560N64 r2585S2624N64
private theorem r2585S2304N256 : Budget r2585Packed 2585 r2585Den 2304 256 588 := @join r2585Packed 2585 r2585Den 2304 128 128 167 421 r2585S2304N128 r2585S2432N128
private theorem r2585S2560N148 : Budget r2585Packed 2585 r2585Den 2560 148 1932 := @join r2585Packed 2585 r2585Den 2560 128 20 1925 7 r2585S2560N128 r2585S2688N20
private theorem r2585S2304N404 : Budget r2585Packed 2585 r2585Den 2304 404 2520 := @join r2585Packed 2585 r2585Den 2304 256 148 588 1932 r2585S2304N256 r2585S2560N148
theorem r2585Part3 : Budget r2585Packed 2585 r2585Den 2304 404 2520 := r2585S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
