#!/usr/bin/env python3
# SPDX-License-Identifier: MIT
# Copyright (c) 2026 Edward B. Baker III
"""Build working manuscripts with latexmk and keep temporary files out of research folders."""
from __future__ import annotations
import argparse
import os
from pathlib import Path
import shutil
import subprocess
import tempfile

ROOT = Path(__file__).resolve().parents[1]
MANUSCRIPTS = {
    'master': ('.', 'chiral_weyl_energy_and_smooth_poincare.tex'),
    'master/01_fixed_type_variational_descent': ('.', 'fixed_type_chiral_energy_descent.tex'),
    'master-2': ('.', 'self_dual_pole_forms_and_smooth_poincare.tex'),
    'master-3': ('.', 'homotopy_four_spheres_by_cases.tex'),
    '06_real_time_dynamics': (
        'investigations-3', 'real_time_geometric_evolution.tex'
    ),
    '07_normalized_metric_spinor': (
        'investigations-3', 'normalized_metric_spinor.tex'
    ),
    '06_real_time_dynamics/02_two_puncture_form_flows': (
        'investigations-3', 'propagation_and_relative_repair.tex'
    ),
    '06_real_time_dynamics/03_inertial_weyl_metrics': (
        'investigations-3', 'inertial_chiral_weyl_energy.tex'
    ),
    '06_real_time_dynamics/04_hyperbolic_yang_mills': (
        'investigations-3', 'hyperbolic_yang_mills_and_chiral_reconstruction.tex'
    ),
    '01_chiral_metric_evolution': ('investigations-1', 'chiral_curvature_and_metric_evolution.tex'),
    '02_bach_flow': ('investigations-1', 'bach_flow_and_smooth_poincare.tex'),
    '03_first_order_twistor': ('investigations-1', 'first_order_twistor_and_smooth_poincare.tex'),
    '03_first_order_twistor/01_sections_and_connections': (
        'investigations-1', 'twistor_sections_and_chiral_weyl_curvature.tex'
    ),
    '03_first_order_twistor/02_dirac_and_twistor_spinors': (
        'investigations-1', 'dirac_twistor_and_yamabe_rigidity.tex'
    ),
    '03_first_order_twistor/01_sections_and_connections/01_neck_geometry': (
        'investigations-1', 'marked_necks_and_chiral_energy.tex'
    ),
    '03_first_order_twistor/01_sections_and_connections/02_dirac_collar_extraction': (
        'investigations-1', 'physical_volume_and_marked_conformal_limits.tex'
    ),
    '03_first_order_twistor/02_dirac_and_twistor_spinors/01_dirac_collar_matching': (
        'investigations-1', 'dirac_transmission_on_marked_collars.tex'
    ),
    '04_hypersurface_immersions': (
        'investigations-1', 'chiral_energy_of_hypersurface_immersions.tex'
    ),
    '04_hypersurface_immersions/01_immersed_handle_constructions': (
        'investigations-1', 'marked_immersed_handle_constructions.tex'
    ),
    '04_hypersurface_immersions/02_two_handle_recognition': (
        'investigations-1', 'recognition_from_marked_morse_heights.tex'
    ),
    '05_collar_deformation_and_surgery': (
        'investigations-1', 'marked_collars_and_smooth_recognition.tex'
    ),
    '05_collar_deformation_and_surgery/01_collar_deformation_and_adapted_coordinates': (
        'investigations-1', 'deformation_of_marked_spherical_collars.tex'
    ),
    '05_collar_deformation_and_surgery/02_handle_isolation_and_marked_surgery': (
        'investigations-1', 'recognition_from_marked_handle_cuts.tex'
    ),
    '06_bour_flow_and_fixed_type_attainment': (
        'investigations-1', 'fixed_type_attainment.tex'
    ),
    '08_cut_geometry_and_chirality': (
        'investigations-1', 'cuts_of_subcritical_conformal_classes.tex'
    ),
    '07_positive_subcritical_entry': (
        'investigations-1', 'positive_subcritical_entry.tex'
    ),
    '08_cut_geometry_and_chirality/01_chirality_ledger': (
        'investigations-1', 'chirality_ledger.tex'
    ),
    '08_cut_geometry_and_chirality/02_seams_and_marked_cuts': (
        'investigations-1', 'seams_and_marked_fillings.tex'
    ),
    '08_cut_geometry_and_chirality/03_tubes_and_exteriors': (
        'investigations-1', 'marked_tubes_and_exteriors.tex'
    ),
    '08_cut_geometry_and_chirality/04_slide_filters': (
        'investigations-1', 'native_cut_obstructions.tex'
    ),
    '08_cut_geometry_and_chirality/05_cuts_from_geometry': (
        'investigations-1', 'geometric_cuts_and_width.tex'
    ),
    '01_chiral_transfer_and_pole_forms': (
        'investigations-2', 'chiral_transfer_and_pole_forms.tex'
    ),
    '02_zero_circles': (
        'investigations-2', 'zero_circles_of_self_dual_pole_forms.tex'
    ),
    '03_lines_and_broken_fibrations': (
        'investigations-2', 'marked_caps_and_the_last_zero_circle.tex'
    ),
    '04_entropy_of_embeddings': (
        'investigations-2', 'entropy_of_embedded_homotopy_four_spheres.tex'
    ),
    '05_certificates': (
        'investigations-2', 'marked_prism_and_presentation_certificates.tex'
    ),
    '13_double_cobordisms_and_reflections': (
        'investigations-2', 'double_cobordisms_and_reflections.tex'
    ),
    '14_andrews_curtis_and_handle_presentations': (
        'investigations-2', 'relator_area_and_handle_presentations.tex'
    ),
    '14_andrews_curtis_and_handle_presentations/01_product_distance_growth': (
        'investigations-2', 'andrews_curtis_product_distance_growth.tex'
    ),
    '14_andrews_curtis_and_handle_presentations/02_six_product_paths': (
        'investigations-2', 'six_product_paths.tex'
    ),
    '14_andrews_curtis_and_handle_presentations/03_relative_handle_moves_and_word_lifts': (
        'investigations-2', 'relative_handle_moves_and_word_lifts.tex'
    ),
    '15_geometric_handle_moves': (
        'investigations-2', 'temporary_pairs_and_marked_cancellation.tex'
    ),
    '06_invariants_and_candidates': (
        'investigations-2', 'smooth_sphere_invariant_comparisons.tex'
    ),
    '07_counterexample_tests/01_examples': (
        'investigations-2', 'marked_surfaces_and_signed_knot_tests.tex'
    ),
    '07_counterexample_tests/02_invariants': (
        'investigations-2', 'genus_pole_and_centered_twistor_tests.tex'
    ),
    '07_counterexample_tests/03_field_theory': (
        'investigations-2', 'marked_field_observables.tex'
    ),
    '07_counterexample_tests/04_twistor_action': (
        'investigations-2', 'the_quartic_twistor_action.tex'
    ),
    '08_last_circle_proof': (
        'investigations-2', 'last_circle_and_smooth_recognition.tex'
    ),
    '08_last_circle_proof/02_quaternionic_annular_fillings': (
        'investigations-2', 'quaternionic_annular_fillings.tex'
    ),
    '08_last_circle_proof/03_smooth_handle_cancellation': (
        'investigations-2', 'smooth_handle_cancellation.tex'
    ),
    '08_last_circle_proof/03_smooth_handle_cancellation/01_inherited_whitney_pairs': (
        'investigations-2', 'inherited_whitney_pairs.tex'
    ),
    '08_last_circle_proof/03_smooth_handle_cancellation/02_signed_presentation_bridge': (
        'investigations-2', 'signed_presentations_and_partial_fillings.tex'
    ),
    '08_last_circle_proof/03_smooth_handle_cancellation/03_carving_presentations': (
        'investigations-2', 'partial_carves_and_smooth_recognition.tex'
    ),
    '09_embedded_surface_disproof': (
        'investigations-2', 'embedded_surfaces_and_exotic_spheres.tex'
    ),
    '09_embedded_surface_disproof/01_obstruction_search': (
        'investigations-2', 'obstruction_search.tex'
    ),
    '09_embedded_surface_disproof/02_standard_sphere_recognition': (
        'investigations-2', 'standard_sphere_recognition.tex'
    ),
    '06_real_time_dynamics/01_punctured_hypercomplex_waves': (
        'investigations-3', 'the_linearized_nijenhuis_wave.tex'
    ),
    '06_real_time_dynamics/05_dirac_twistor_evolution': (
        'investigations-3', 'inertial_twistor_energy.tex'
    ),
    '06_real_time_dynamics/06_expanding_einstein_metrics': (
        'investigations-3', 'conformal_infinity_and_smooth_recognition.tex'
    ),
    '01_generalized_isothermal_coordinates': ('initial-investigations', 'generalized_isothermal_wave_metrics.tex'),
    '02_chiral_descent_and_double_copy': ('initial-investigations', 'chiral_connection_descent_and_double_copy.tex'),
}

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('branches', nargs='*', help='Branch names; omit to build all.')
    parser.add_argument('--list', action='store_true', help='List source paths without building.')
    parser.add_argument('--output-root', type=Path, default=ROOT / 'output/pdf')
    args = parser.parse_args()
    selected = args.branches or list(MANUSCRIPTS)
    unknown = set(selected) - MANUSCRIPTS.keys()
    if unknown:
        parser.error('Unknown branch: ' + ', '.join(sorted(unknown)))
    if not args.list and not shutil.which('latexmk'):
        parser.error('latexmk is required; install a TeX distribution first.')
    build_env = os.environ.copy()
    build_env['BIBINPUTS'] = os.pathsep.join(
        (str(ROOT / 'references'), str(ROOT / 'papers/investigations-2/reviews'),
         build_env.get('BIBINPUTS', ''))
    )
    for branch in selected:
        series, filename = MANUSCRIPTS[branch]
        source = ROOT / 'papers' / series / branch / 'manuscript' / filename
        if args.list:
            print(source.relative_to(ROOT))
            continue
        with tempfile.TemporaryDirectory(prefix='poincare-tex-') as temporary:
            command = ['latexmk', '-pdf', '-interaction=nonstopmode', '-halt-on-error',
                       '-file-line-error', '-outdir=' + temporary, str(source)]
            result = subprocess.run(
                command, cwd=source.parent, env=build_env, capture_output=True, text=True
            )
            if result.returncode:
                print(result.stdout[-12000:])
                print(result.stderr[-3000:])
                return result.returncode
            pdf = Path(temporary) / source.with_suffix('.pdf').name
            if not pdf.is_file() or not pdf.read_bytes().startswith(b'%PDF-'):
                raise RuntimeError('Build did not produce a PDF: ' + str(source))
            destination = args.output_root / branch / pdf.name
            destination.parent.mkdir(parents=True, exist_ok=True)
            shutil.copy2(pdf, destination)
            print('BUILT', destination)
    return 0

if __name__ == '__main__':
    raise SystemExit(main())
